From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paper-muncher: init at 0.8.0
Date: Tue, 29 Sep 2026 11:36:49 +0000
Message-ID: <568230.patch.75486b139ff7@nixpkgs.nixlore.dev>
In-Reply-To: <568230@nixpkgs.nixlore.dev>
References: <568230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568230/commits/75486b139ff7ffa2873212f521ef1c8900f1cdae
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add paper-muncher, the HTML/XHTML/SVG/Markdown to PDF/image converter
that Odoo builds as a wkhtmltopdf replacement. It is a C++20 modules
build driven by cutekit, which upstream fetches at build time: the
nine codeberg externs (karm, cat and the ce-* toolchain libraries)
are pinned to the commits recorded upstream in project.lock and
provided as local git repositories so the build stays hermetic.

The pins are not meant to be maintained by hand: the included
update.py reads the upstream project.lock of a release and rewrites
the externs block (wired as passthru.updateScript), computing each
hash as fetchFromCodeberg/fetchurl would, so nixpkgs-update can keep
the package rolling with a single run.

cutekit invokes clang++ directly (toolchain llvm), bypassing the Nix
cc-wrapper's include wiring, so the libc++ and C header search paths
are given explicitly; the LLVM libunwind pkg-config file is generated
by hand for its unw_*, and libgcc_s covers _Unwind_Resume.

Build-verified end to end: the binary renders HTML to a valid PDF
from its share assets (user agent stylesheets + embedded fonts), and
--sandboxed activates the seccomp+landlock hardening.

@moduon MT-16039
Assisted-by: Goose + GLM 5.3 Flash
---
 pkgs/by-name/cu/cutekit/package.nix        |   1 +
 pkgs/by-name/pa/paper-muncher/package.nix  | 184 +++++++++++++++++++++
 pkgs/by-name/pa/paper-muncher/sources.json |  69 ++++++++
 pkgs/by-name/pa/paper-muncher/update.py    | 105 ++++++++++++
 4 files changed, 359 insertions(+)
 create mode 100644 pkgs/by-name/pa/paper-muncher/package.nix
 create mode 100644 pkgs/by-name/pa/paper-muncher/sources.json
 create mode 100644 pkgs/by-name/pa/paper-muncher/update.py

diff --git a/pkgs/by-name/cu/cutekit/package.nix b/pkgs/by-name/cu/cutekit/package.nix
index 446c76efb480..b9c42915dffa 100644
--- a/pkgs/by-name/cu/cutekit/package.nix
+++ b/pkgs/by-name/cu/cutekit/package.nix
@@ -9,6 +9,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cutekit";
   version = "0.12.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "cute-engineering";
diff --git a/pkgs/by-name/pa/paper-muncher/package.nix b/pkgs/by-name/pa/paper-muncher/package.nix
new file mode 100644
index 000000000000..5d1a25a721b9
--- /dev/null
+++ b/pkgs/by-name/pa/paper-muncher/package.nix
@@ -0,0 +1,184 @@
+{
+  lib,
+  cutekit,
+  fetchFromCodeberg,
+  fetchurl,
+  glibc,
+  jq,
+  libseccomp,
+  linuxHeaders,
+  llvmPackages_22,
+  ninja,
+  pkg-config,
+  python3,
+  stdenv,
+  git,
+  writeTextDir,
+}:
+
+let
+  data = builtins.fromJSON (builtins.readFile ./sources.json);
+  toolchain = llvmPackages_22.clangUseLLVM;
+
+  # Dependencies fetched from codeberg by the `ck` wrapper in upstream.
+  # Pinned to the commits recorded in the upstream `project.lock`.
+  # `update.py` (via `passthru.updateScript`) regenerates `sources.json`.
+  externs = lib.mapAttrs (
+    _: e:
+    fetchFromCodeberg {
+      inherit (e)
+        owner
+        repo
+        rev
+        hash
+        ;
+    }
+  ) data.externs;
+
+  # cutekit invokes clang++ directly (the target sets toolchain = llvm),
+  # bypassing the Nix cc-wrapper's default include wiring, so the libc++
+  # and C header search paths are given explicitly, and libgcc_s is
+  # linked for _Unwind_Resume.
+  cxxFlagsExtra = lib.concatStringsSep " " [
+    "-nostdlibinc"
+    "-cxx-isystem ${llvmPackages_22.libcxx.dev}/include/c++/v1"
+    "-isystem ${llvmPackages_22.libcxx.dev}/include/c++/v1"
+    "-idirafter ${glibc.dev}/include"
+    "-idirafter ${linuxHeaders}/include"
+  ];
+
+  ckProps = [
+    "--release"
+    # epoll is the async backend compatible with the seccomp sandbox.
+    "--props:async=epoll"
+    "--prefix=$out"
+    (lib.escapeShellArg "--props:ck-cxxflags-extra=${cxxFlagsExtra}")
+    "--props:ck-ldflags-extra=-lgcc_s"
+  ];
+
+  # LLVM's libunwind ships no pkg-config file, and it must be discoverable
+  # via karm's `unwind` extern (looked up as `libunwind`, since nixpkgs'
+  # libunwind lacks the unw_* ABI).
+  libunwindPc = writeTextDir "libunwind.pc" ''
+    Name: unwind
+    Description: LLVM libunwind
+    Version: ${llvmPackages_22.libunwind.version}
+    Libs: -L${llvmPackages_22.libunwind}/lib -lunwind
+    Cflags: -I${llvmPackages_22.libunwind.dev}/include
+  '';
+
+  hostPkgConfigPathVar =
+    # The nix pkg-config wrapper reads PKG_CONFIG_PATH_<host-platform>.
+    lib.replaceStrings [ "-" ] [ "_" ] stdenv.hostPlatform.config;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "paper-muncher";
+  inherit (data) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    inherit (data.src) url hash;
+  };
+
+  nativeBuildInputs = [
+    cutekit
+    git
+    jq
+    llvmPackages_22.bintools-unwrapped
+    llvmPackages_22.llvm
+    ninja
+    pkg-config
+    toolchain
+  ];
+
+  buildInputs = [
+    libseccomp
+    llvmPackages_22.libunwind
+  ];
+
+  postPatch =
+    # cutekit normally downloads git externs into .cutekit/externs on
+    # first use; provide the pinned sources as local git repos instead
+    # so the build stays hermetic. The lockfile's pinned commits are
+    # removed because cutekit accepts any HEAD when none are recorded.
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (name: src: ''
+        mkdir -p .cutekit/externs/${name}
+        cp -r --no-preserve=all ${src}/. .cutekit/externs/${name}/
+        git -C .cutekit/externs/${name} init -q
+        git -C .cutekit/externs/${name} -c user.email=nixbld@localhost -c user.name=nixbld add -A
+        git -C .cutekit/externs/${name} -c user.email=nixbld@localhost -c user.name=nixbld commit -qm init
+      '') externs
+    )
+    + ''
+      jq 'del(.externs[].commit)' project.lock > project.lock.tmp
+      mv project.lock.tmp project.lock
+
+      # cutekit shells out to git for version stamping; the tarball has no .git.
+      git init -q
+      git config user.email "nixbld@localhost"
+      git config user.name "nixbld"
+      git add -A
+      git commit -qm "release v${finalAttrs.version}"
+    '';
+
+  # cutekit keeps a user cache under $HOME/.cutekit.
+  HOME = "/build";
+
+  # cutekit's `package` command builds the component and installs its
+  # products (bin/ + share/) under the baked-in prefix.
+  buildPhase = ''
+    runHook preBuild
+
+    # cutekit resolves CC/CXX/LD/AR from the environment at build time.
+    export CC="${toolchain}/bin/clang"
+    export CXX="${toolchain}/bin/clang++"
+    export LD="${toolchain}/bin/clang++"
+    export AR="llvm-ar"
+
+    # Expose LLVM's libunwind to cutekit's pkg-config discovery.
+    export PKG_CONFIG_PATH_${hostPkgConfigPathVar}="${libunwindPc}:''${PKG_CONFIG_PATH_${hostPkgConfigPathVar}:-}"
+
+    python3 -m cutekit package \
+      ${lib.concatStringsSep " \\\n      " ckProps} \
+      --sysroot="$TMPDIR/pkgroot" \
+      paper-muncher
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    # The prefix is the eventual store path, which does not exist in the
+    # sandbox; cutekit therefore stages products under the sysroot.
+    mkdir -p "$out"
+    cp -a "$TMPDIR"/pkgroot/nix/store/*/* "$out/"
+    runHook postInstall
+  '';
+
+  passthru = {
+    # Rewrites sources.json from the upstream project.lock of the given
+    # version, keeping the derivation reviewable and nixpkgs-update
+    # friendly.
+    updateScript = [
+      python3
+      ./update.py
+    ];
+  };
+
+  meta = {
+    description = "Convert web pages into documents (HTML to PDF)";
+    longDescription = ''
+      Paper Muncher munches the web into crisp documents. It converts
+      HTML, XHTML, SVG and Markdown into PDFs or images, aiming to be a
+      drop-in replacement for wkhtmltopdf with faster rendering.
+    '';
+    homepage = "https://github.com/odoo/paper-muncher";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ yajo ];
+    mainProgram = "paper-muncher";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/pa/paper-muncher/sources.json b/pkgs/by-name/pa/paper-muncher/sources.json
new file mode 100644
index 000000000000..6f8559823649
--- /dev/null
+++ b/pkgs/by-name/pa/paper-muncher/sources.json
@@ -0,0 +1,69 @@
+{
+  "version": "0.8.0",
+  "src": {
+    "url": "https://github.com/odoo/paper-muncher/archive/refs/tags/v0.8.0.tar.gz",
+    "hash": "sha256-wY0j+o3KhNhMQr4avp+9p5ZrjoBO7NJ2hgFDWYY2gmM="
+  },
+  "externs": {
+    "cute-engineering/cat": {
+      "owner": "cute-engineering",
+      "repo": "cat",
+      "rev": "90d53f480be8552ffffed64861c551830a06746d",
+      "hash": "sha256-qCAKvRN72wMBopnAxW9/7SeyxjYjw751Hw5VAwrwyOw="
+    },
+    "cute-engineering/ce-bootfs": {
+      "owner": "cute-engineering",
+      "repo": "ce-bootfs",
+      "rev": "07f00223a9dc333ce81e11016887331b11d8e78b",
+      "hash": "sha256-u+NWrYHQgnzMUHN2y/2XdqY//qeXz3cVruL95hx2bsY="
+    },
+    "cute-engineering/ce-heap": {
+      "owner": "cute-engineering",
+      "repo": "ce-heap",
+      "rev": "664de4bd5c3810da1a679724c3533204f30e80f8",
+      "hash": "sha256-m02CKQ1ChnZebH9z2520UvPEJk5dQC3zENEW/qIEXLM="
+    },
+    "cute-engineering/ce-libc": {
+      "owner": "cute-engineering",
+      "repo": "ce-libc",
+      "rev": "f7bc62eeef96e8525818ee97184da685b26badef",
+      "hash": "sha256-KeCIJTg3Zgv72ljFlWIEZB7/KxNXy6DjBtg3QZLbgqg="
+    },
+    "cute-engineering/ce-libm": {
+      "owner": "cute-engineering",
+      "repo": "ce-libm",
+      "rev": "8301826a0f0eac2cfa98fe0e88205225196a1a59",
+      "hash": "sha256-uoK8lk6UzEQu41hvYHutG8Wme8PphrzHPvstio2Wwg0="
+    },
+    "cute-engineering/ce-mdi": {
+      "owner": "cute-engineering",
+      "repo": "ce-mdi",
+      "rev": "6403ae0f9867c2a01b7d982081fe554b627cda8e",
+      "hash": "sha256-uiA2fK7keAdA41swxmjgA4uD3VRkq0bLtqsdyaR7ZnA="
+    },
+    "cute-engineering/ce-stdcpp": {
+      "owner": "cute-engineering",
+      "repo": "ce-stdcpp",
+      "rev": "e92e902d4b3ebad8c79cebc7e059b7a1b4f075ff",
+      "hash": "sha256-vDv65wlR16wyV8cjyFpBXcOhhHJ+fLLrU3b0oaktMUE="
+    },
+    "cute-engineering/ce-targets": {
+      "owner": "cute-engineering",
+      "repo": "ce-targets",
+      "rev": "28728bc72f837549261ace928815b34f709bbaec",
+      "hash": "sha256-GUIsdhLw1CTu7dDeST0fCy67Da/sZo0Fixw59zFM/8c="
+    },
+    "skift/assets": {
+      "owner": "skift",
+      "repo": "assets",
+      "rev": "52ff6480ff3c4b25d1e7b7bda820e9c7e4fc5488",
+      "hash": "sha256-rzJSZ9KzGEQIAOjs9la7lYA6hnUXJKdjbovJUh4iHpI="
+    },
+    "skift/karm": {
+      "owner": "skift",
+      "repo": "karm",
+      "rev": "0ef199b07cde2f03380d1edac2f3d9984ac7cd0f",
+      "hash": "sha256-sT+PBptJ4G17qrGn3oFxm5GZDK68KUtNBMMwKlmUvP8="
+    }
+  }
+}
diff --git a/pkgs/by-name/pa/paper-muncher/update.py b/pkgs/by-name/pa/paper-muncher/update.py
new file mode 100644
index 000000000000..94a67b896974
--- /dev/null
+++ b/pkgs/by-name/pa/paper-muncher/update.py
@@ -0,0 +1,105 @@
+#!/usr/bin/env python3
+"""update-script for paper-muncher.
+
+Reads the `project.lock` of the upstream release tarball and regenerates
+`sources.json`.
+
+Usage: update.py <new-version>
+"""
+import json
+import subprocess
+import sys
+import tarfile
+import tempfile
+import urllib.request
+from pathlib import Path
+
+REPO = "odoo/paper-muncher"
+CODEBERG = "https://codeberg.org"
+THIS_DIR = Path(__file__).parent
+SOURCES_JSON = THIS_DIR / "sources.json"
+
+
+def download(url: str, dest: Path):
+    urllib.request.urlretrieve(url, dest)
+
+
+def nix_hash(args: list[str]) -> str:
+    r = subprocess.run(["nix", "hash", *args], capture_output=True, text=True, check=True)
+    return r.stdout.strip()
+
+
+def extract_strip(tarball: Path, tmpdir: Path) -> Path:
+    """Extract, stripping the leading path component like `fetchzip`."""
+    extract_dir = tmpdir / "extract"
+    extract_dir.mkdir()
+    with tarfile.open(tarball) as tar:
+        tar.extractall(extract_dir, filter="tar")
+    entries = [e for e in extract_dir.iterdir() if e.is_dir()]
+    assert len(entries) == 1, entries
+    return entries[0]
+
+
+def path_hash(tree_dir: Path) -> str:
+    """Hash a normalized tree like `fetchFromCodeberg` (fetchzip)."""
+    return nix_hash(["path", "--sri", "--type", "sha256", str(tree_dir)])
+
+
+def file_hash(tarball: Path) -> str:
+    """Hash a raw file like `fetchurl`."""
+    return nix_hash(["file", "--sri", "--type", "sha256", str(tarball)])
+
+
+def codeberg_sri(owner: str, repo: str, rev: str) -> str:
+    url = f"{CODEBERG}/{owner}/{repo}/archive/{rev}.tar.gz"
+    with tempfile.TemporaryDirectory() as tmp:
+        tmp = Path(tmp)
+        tarball = tmp / "extern.tar.gz"
+        download(url, tarball)
+        tree = extract_strip(tarball, tmp)
+        return path_hash(tree)
+
+
+def main():
+    if len(sys.argv) != 2:
+        print(__doc__, file=sys.stderr)
+        sys.exit(2)
+    version = sys.argv[1].lstrip("v")
+
+    src_url = f"https://github.com/{REPO}/archive/refs/tags/v{version}.tar.gz"
+
+    with tempfile.TemporaryDirectory() as tmp:
+        tmp = Path(tmp)
+        tarball = tmp / "src.tar.gz"
+        download(src_url, tarball)
+        src_hash = file_hash(tarball)
+        src = extract_strip(tarball, tmp)
+        lock = json.loads((src / "project.lock").read_text())
+
+    externs = {}
+    for ext_id, info in lock["externs"].items():
+        assert info["git"].startswith(CODEBERG)
+        owner, repo = info["git"][len(CODEBERG) + 1 :].removesuffix(".git").split("/")
+        externs[ext_id] = {
+            "owner": owner,
+            "repo": repo,
+            "rev": info["commit"],
+            "hash": codeberg_sri(owner, repo, info["commit"]),
+        }
+
+    SOURCES_JSON.write_text(
+        json.dumps(
+            {
+                "version": version,
+                "src": {"url": src_url, "hash": src_hash},
+                "externs": dict(sorted(externs.items())),
+            },
+            indent=2,
+        )
+        + "\n"
+    )
+    print(f"updated to {version}")
+
+
+if __name__ == "__main__":
+    main()
