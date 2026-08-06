From: "smudge" <189092906+smudgebun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vpkedit: 4.4.2 -> 5.0.0.4
Date: Thu, 06 Aug 2026 03:22:38 +0000
Message-ID: <549738.patch.0e0187b7784b@nixpkgs.nixlore.dev>
In-Reply-To: <549738@nixpkgs.nixlore.dev>
References: <549738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549738/commits/0e0187b7784b3ad3f6d89f393d620cdcd452ff79
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpkedit/README.md             |  17 +
 pkgs/by-name/vp/vpkedit/generate-deps.py      | 299 ++++++++++++++++++
 .../vp/vpkedit/minizip-ng-bzip2-fix.patch     |  14 +
 pkgs/by-name/vp/vpkedit/package.nix           | 206 ++++++------
 .../patches/fix-config-and-i18n-paths.patch   |  21 --
 .../vpkedit/patches/fix-installer-cmake.patch | 162 ----------
 .../patches/fix-miniz-cmake-dirs.patch        |  28 --
 .../patches/fix-qquaternion-include.patch     |  10 -
 8 files changed, 448 insertions(+), 309 deletions(-)
 create mode 100644 pkgs/by-name/vp/vpkedit/README.md
 create mode 100644 pkgs/by-name/vp/vpkedit/generate-deps.py
 create mode 100644 pkgs/by-name/vp/vpkedit/minizip-ng-bzip2-fix.patch
 delete mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch
 delete mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch
 delete mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch
 delete mode 100644 pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch

diff --git a/pkgs/by-name/vp/vpkedit/README.md b/pkgs/by-name/vp/vpkedit/README.md
new file mode 100644
index 000000000000..c6b36268b896
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/README.md
@@ -0,0 +1,17 @@
+# VPKEdit
+
+## Generating Dependencies List
+
+This package uses a helper script ([generate-deps.py](./generate-deps.py)) to generate its dependencies list. The script runs CMake to generate the build files and captures `stdout` to generate a list of all `FetchContent` calls, both making them into nix `fetchgit` functions and adding them to `cmakeFlags` as `cmakeFeatures`, which it then prints to `stdout`.
+
+Inside [generate-deps.py](./generate-deps.py) is a comment explaining how to manually add dependencies to it if it isn't picking them up automatically.
+
+### Example
+
+```sh
+nix develop .#vpkedit
+nix shell nixpkgs#{nix-prefetch-git,git,python3}
+git clone --recurse-submodules --branch ${tag} https://github.com/craftablescience/VPKEdit.git
+cd VPKEdit
+python ../generate-deps.py -n --args -DCPACK_GENERATOR=DEB -DCMAKE_BUILD_TYPE=Release
+```
diff --git a/pkgs/by-name/vp/vpkedit/generate-deps.py b/pkgs/by-name/vp/vpkedit/generate-deps.py
new file mode 100644
index 000000000000..d27d5d17fc71
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/generate-deps.py
@@ -0,0 +1,299 @@
+# Modified version of the dependencies script found at
+# https://github.com/underscorejoser/MareTF/blob/4968d457674bcda3c6f92c54b0b1c70a33829dd8/.build-aux/fetchcontent2flatpak.py
+# Under the MIT License
+import argparse
+import json
+import os
+import re
+import shutil
+import subprocess
+import sys
+import tempfile
+from pathlib import Path
+from typing import Final
+
+FETCHCONTENT_REGEX: Final[str] = (
+    r"^--\ Fetching\ (?P<name>.+)\ (?P<url>.+)\ (?P<commit>.+)\n?$"
+)
+SHA1_REGEX: Final[str] = r"^[0-9a-f]{40}$"
+
+
+class FetchContent:
+    name: str
+    url: str
+    branch: str | None = None
+    commit: str | None = None
+    tag: str | None = None
+    custom_flag: str | None = None
+
+    def __init__(
+        self, name: str, url: str, rev: str, custom_flag: str | None = None
+    ) -> None:
+        self.name = name
+        self.url = url
+
+        if custom_flag:
+            self.custom_flag = custom_flag
+
+        if not re.match(SHA1_REGEX, rev, re.IGNORECASE):
+            self.branch = rev
+
+            # Maybe not a good idea running processes on __init__?
+            result = subprocess.run(
+                ["git", "ls-remote", url, rev], stdout=subprocess.PIPE, text=True
+            )
+            if result.returncode == 0:
+                output = result.stdout.rstrip().split()
+
+                if re.match(SHA1_REGEX, output[0], re.IGNORECASE):
+                    self.commit = output[0]
+                if output[1].startswith("refs/tags/"):
+                    self.tag = output[1].split("/")[2]
+        else:
+            self.commit = rev
+
+
+def parse_stdout(command: list[str]) -> list[FetchContent]:
+    matches: list[FetchContent] = []
+
+    process = subprocess.Popen(
+        command,
+        stdout=subprocess.PIPE,
+        stderr=sys.stderr,
+        text=True,
+        bufsize=1,
+    )
+
+    if process.stdout:
+        for line in process.stdout:
+            line = line.rstrip()
+            print(line)
+
+            try_match = re.match(FETCHCONTENT_REGEX, line)
+            if try_match:
+                name, url, rev = try_match.groups()
+                matches.append(FetchContent(name, url, rev))
+
+        process.stdout.close()
+
+    returncode = process.wait()
+    if returncode != 0:
+        raise subprocess.CalledProcessError(returncode, command)
+
+    return matches
+
+
+def flatpak_configure(
+    build_dir: str, runtime: str, additional_args: list[str] = []
+) -> list[FetchContent]:
+    flatpak = shutil.which("flatpak")
+    cwd = os.getcwd()
+
+    if not flatpak:
+        raise FileNotFoundError("flatpak")
+
+    command = [
+        flatpak,
+        "run",
+        "--devel",
+        "--share=network",
+        f"--filesystem={cwd}",
+        f"--filesystem={build_dir}",
+        "--command=cmake",
+        runtime,
+        "-B",
+        build_dir,
+        *additional_args,
+    ]
+    return parse_stdout(command)
+
+
+def local_configure(
+    build_dir: str, additional_args: list[str] = []
+) -> list[FetchContent]:
+    cmake = shutil.which("cmake")
+
+    if not cmake:
+        raise FileNotFoundError("cmake")
+
+    command = [cmake, "-B", build_dir, *additional_args]
+    return parse_stdout(command)
+
+
+def to_flatpak(sources: list[FetchContent]):
+    sources_array: list[dict[str, str]] = []
+    flags: list[str] = []
+
+    for source in sources:
+        obj = {
+            "type": "git",
+            "url": source.url,
+            "dest": f"_deps/{source.name.lower()}",
+        }
+
+        if source.commit:
+            obj.update({"commit": source.commit})
+        if source.tag:
+            obj.update({"tag": source.tag})
+        # elif source.branch:
+        #     obj.update({"branch": source.branch})
+
+        sources_array.append(obj)
+
+        env = (
+            source.custom_flag
+            if source.custom_flag
+            else f"FETCHCONTENT_SOURCE_DIR_{source.name.upper()}"
+        )
+        # Assumes `builddir: true` on manifest
+        flags.append(f"-D{env}=../_deps/{source.name.lower()}")
+
+    sources_json = json.dumps(sources_array, indent=4)
+
+    return (sources_json, "\n".join(flags))
+
+def parse_nixout(command: list[str]) -> str:
+    out: str = ""
+
+    process = subprocess.run(
+        command,
+        text=True,
+        bufsize=1,
+        capture_output=True,
+    )
+
+    if process.stdout:
+        out = process.stdout
+    return out
+
+def nix_fetch(url: str, rev: str, tag: str):
+    nix_prefetch_git = shutil.which("nix-prefetch-git")
+    hash: str = "FAILED"
+    if not nix_prefetch_git:
+        raise FileNotFoundError("nix-prefetch-git")
+
+    if rev:
+        command = [
+            nix_prefetch_git,
+            "--url",
+            url,
+            "--rev",
+            rev,
+            "--quiet",
+            "--fetch-submodules",
+            "--no-add-path"
+        ]
+    elif tag:
+        command = [
+            nix_prefetch_git,
+            "--url",
+            url,
+            "--rev",
+            f"refs/tags/{tag}",
+            "--quiet",
+            "--fetch-submodules",
+            "--no-add-path"
+        ]
+    else:
+        command = []
+
+    print(f"nix-prefetch-git: fetching {url}")
+    try:
+        hash = json.loads(f"{parse_nixout(command)}")['hash']
+    except ValueError:
+        print(f"nix-prefetch-git: failed to fetch {url}. re-run or fetch manually")
+
+    return hash
+
+def to_nix(sources: list[FetchContent]):
+    lines: list[str] = []
+    flags: list[str] = []
+
+    flags.append("cmakeFlags = with finalAttrs; [")
+
+    for source in sources:
+        lines.append(f"{source.name.lower()}-src = fetchgit {{")
+        lines.append(f'  url = "{source.url}";')
+        if source.tag:
+            lines.append(f'  tag = "{source.tag}";')
+        elif source.commit:
+            lines.append(f'  rev = "{source.commit}";')
+        lines.append(f'  hash = "{nix_fetch(f"{source.url}",f"{source.commit}",f"{source.tag}")}";')
+        lines.append("};\n")
+
+        env = (
+            source.custom_flag
+            if source.custom_flag
+            else f"FETCHCONTENT_SOURCE_DIR_{source.name.upper()}"
+        )
+        flags.append(f'  (lib.cmakeFeature "{env}" "${{{source.name.lower()}-src}}")')
+
+    flags.append("];")
+
+    return ("\n".join(lines), "\n".join(flags))
+
+
+def main() -> int:
+    parser = argparse.ArgumentParser()
+    parser.add_argument("--runtime", "-r")
+    parser.add_argument("--output", "-o")
+    parser.add_argument("--to-flatpak", "-f", action="store_true")
+    parser.add_argument("--to-nix", "-n", action="store_true")
+    parser.add_argument("--args", action="store_true")
+
+    opts, args = parser.parse_known_args()
+    args = args if opts.args else []
+
+    matches: list[FetchContent] = []
+
+    if opts.to_flatpak or opts.to_nix:
+        with tempfile.TemporaryDirectory() as build_dir:
+            try:
+                if opts.runtime:
+                    matches.extend(flatpak_configure(build_dir, opts.runtime, args))
+                else:
+                    matches.extend(local_configure(build_dir, args))
+            except FileNotFoundError as err:
+                print(f'File "{err}" was not found!')
+                return 1
+            except subprocess.CalledProcessError as err:
+                print(f'Subprocess "{" ".join(err.cmd)}" failed!')
+                return 1
+    else:
+        print("You need to specify either --to-flatpak or --to-nix")
+        return 1
+
+# appended manually because of how it gets fetched
+# for any others that also don't get picked up by the script add them here
+
+    matches.append(
+        FetchContent(
+            "cryptopp",
+            "https://github.com/weidai11/cryptopp",
+            "master",
+            "CRYPTOPP_SOURCES",
+        )
+    )
+
+    if opts.to_flatpak:
+        sources, flags = to_flatpak(matches)
+
+        print()
+        if opts.output:
+            path = Path(opts.output)
+            path.write_text(sources)
+        else:
+            print(sources)
+
+        print(flags)
+    elif opts.to_nix:
+        sources, flags = to_nix(matches)
+        print()
+        print(sources)
+        print(flags)
+
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/pkgs/by-name/vp/vpkedit/minizip-ng-bzip2-fix.patch b/pkgs/by-name/vp/vpkedit/minizip-ng-bzip2-fix.patch
new file mode 100644
index 000000000000..273f5e8e690a
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/minizip-ng-bzip2-fix.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6a43efe..395b5f0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -272,9 +272,6 @@ if(MZ_BZIP2)
+     elseif(MZ_FETCH_LIBS)
+         clone_repo(bzip2 https://gitlab.com/bzip2/bzip2.git master)
+         set(BZ_VERSION "1.1.0")
+-        configure_file (
+-            ${BZIP2_SOURCE_DIR}/bz_version.h.in
+-            ${BZIP2_SOURCE_DIR}/bz_version.h)
+
+         # BZip2 repository does not support cmake so we have to create
+         # the bzip2 library ourselves
diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
index 0922f320cb03..0f960bab17bf 100644
--- a/pkgs/by-name/vp/vpkedit/package.nix
+++ b/pkgs/by-name/vp/vpkedit/package.nix
@@ -1,134 +1,161 @@
 {
+  cmake,
+  qt6,
+  ninja,
   lib,
   stdenv,
   fetchgit,
   fetchFromGitHub,
-  cmake,
-  openssl,
-  qt6,
-  zlib-ng,
-  bzip2,
-  xz,
+  versionCheckHook,
+  libwebp,
   zstd,
+  miniz,
+  qoi,
+  hat-trie,
+  makeBinaryWrapper,
+  xz,
+  zlib-ng,
   cryptopp,
-  pkg-config,
-  makeWrapper,
-  versionCheckHook,
+  bzip2,
+  enableLto ? true,
+  wrapGui ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+
+  # `version` and `tag` are set differently because of inconsistencies in release and tag naming schemes
+  # setting them this way prevents the versionCheckProgram from failing
+
   pname = "vpkedit";
-  version = "4.4.2";
+  version = "5.0.0-beta.4";
 
   src = fetchFromGitHub {
     owner = "craftablescience";
     repo = "VPKEdit";
-    tag = "v${finalAttrs.version}";
+    tag = "v5.0.0.4";
     fetchSubmodules = true;
-    hash = "sha256-bxY190G12djkyfprrNt83+qzya44fnYV6Ij7D8SWelQ=";
+    hash = "sha256-gdH+iowpNvWeh1UOSdehKKYvzqqvmrkM0aHe2RtwFdo=";
   };
 
-  # The following sources should be updated according to what was available
-  # at the time of VPKEdit's release, according to the vendored submodules
-  # and their nested submodules. These need to exist to avoid CMake's
-  # FetchContent trying to pull stuff over the network.
-  #
-  #
-  # v4.4.2
-  # |
-  # --> src/thirdparty/sourcepp @ 5bb0e05
-  #   |
-  #   --> ext/cryptopp (which is actually cryptopp-cmake) @ d2b07a
-  #   | |
-  #   | --> sources cryptopp (the actual one) from latest release tag of https://github.com/weidai11/cryptopp
-  #   |
-  #   --> ext/minizip-ng @ fe5fedc
-  #     |
-  #     --> sources zlib from stable branch of https://github.com/zlib-ng/zlib-ng (pinned to latest release tag)
-  #     |
-  #     --> sources bzip2 from master branch of https://sourceware.org/git/bzip
-  #     |
-  #     --> sources xz from master branch of https://github.com/tukaani-project/xz
-  #     |   (i used the most recent release tag. slightly newer than what would've been used, but only minor version changes)
-  #     |
-  #     --> sources zstd from release branch of https://github.com/facebook/zstd (pinned to latest release tag)
-
-  cryptopp-src = fetchgit {
-    url = "https://github.com/weidai11/cryptopp.git";
-    tag = "CRYPTOPP_8_9_0";
-    hash = "sha256-HV+afSFkiXdy840JbHBTR8lLL0GMwsN3QdwaoQmicpQ=";
-  };
+  # these sources are generated using the generate-deps.py script
+  # we only fetch those not already in nixpkgs and upstream's forks
+  # when the nixpkgs src is incompatible
 
-  zlib-src = fetchgit {
-    url = "https://github.com/zlib-ng/zlib-ng.git";
-    tag = "2.2.4";
-    hash = "sha256-NZgnctJ6nA8Pp+wQ70p6m01LwY3wyl4G5bnLhQZYfps=";
+  bufferstream-src = fetchgit {
+    url = "https://github.com/craftablescience/BufferStream";
+    rev = "070a5f0a510da1b982dd68f204ad154d8aaf55b1";
+    hash = "sha256-wBmBEPceJUSFYk6Ctq49Uufhv8TYHvb0Jhpl9YjZDKc=";
   };
 
-  bzip2-src = fetchgit {
-    url = "git://sourceware.org/git/bzip2.git";
-    rev = "fbc4b11da543753b3b803e5546f56e26ec90c2a7";
-    hash = "sha256-kg/y9ZGbvaQd86tXxekxcv+h8nbNk3UvWad50fm5FtA=";
+  cmp_compressonator-src = fetchgit {
+    url = "https://github.com/craftablescience/compressonator";
+    rev = "a599efbe2e30f7c8e3287e15436ec6c1be580b99";
+    hash = "sha256-twGuceidzUXm6/h6SxK76A6iCO2mmxW7nGKnOyfTuf4=";
   };
 
-  xz-src = fetchgit {
-    url = "https://github.com/tukaani-project/xz.git";
-    tag = "v5.8.0";
-    hash = "sha256-oH9aI5norOBIzyybYU3SnHJL8PXJ9lmZRX/RN0e+NXs=";
+  cryptopp-cmake-src = fetchgit {
+    url = "https://github.com/abdes/cryptopp-cmake";
+    rev = "866aceb8b13b6427a3c4541288ff412ad54f11ea";
+    hash = "sha256-BjCehnZeTZ87eb0NBEilHFw0BMlpV08Ms+vjP+8dw8o=";
   };
 
-  zstd-src = fetchgit {
-    url = "https://github.com/facebook/zstd.git";
-    tag = "v1.5.7";
-    hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
+  minizip-ng-src = fetchgit {
+    url = "https://github.com/craftablescience/minizip-ng";
+    rev = "567affbf0caf11c5a0e1f76f722fbadc65c6efd9";
+    hash = "sha256-5n4/+nLigrDmsCHI74KO9tANCAcUeAaxcfTHxQ4Le/w=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
-    pkg-config
+    makeBinaryWrapper
+    ninja
     cmake
-    makeWrapper
     qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    bzip2
-    cryptopp
-    openssl
     qt6.qtbase
     qt6.qttools
-    xz
-    zlib-ng
-    zstd
   ];
 
-  cmakeFlags = with finalAttrs; [
-    (lib.cmakeFeature "CRYPTOPP_SOURCES" "${cryptopp-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZLIB" "${zlib-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_BZIP2" "${bzip2-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBLZMA" "${xz-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZSTD" "${zstd-src}")
-    (lib.cmakeBool "MZ_OPENSSL" true)
-  ];
+  # for an explanation of FETCHCONTENT_SOURCE_DIR flags see:
+  # * https://cmake.org/cmake/help/latest/module/FetchContent.html#variable:FETCHCONTENT_SOURCE_DIR_%3CuppercaseName%3E
+  # necessary here to prevent cmake from trying and failing to access the network
+  # this list is mostly generated by the generate-deps.py script, with a few modifications
+  cmakeFlags =
+    with finalAttrs;
+    [
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_BUFFERSTREAM" "${bufferstream-src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CMP_COMPRESSONATOR" "${cmp_compressonator-src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CRYPTOPP-CMAKE" "${cryptopp-cmake-src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TSL_HAT_TRIE" "${hat-trie.src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MINIZ" "${miniz.src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MINIZIP-NG" "/build/minizip-ng")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZLIB" "${zlib-ng.src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBLZMA" "/build/liblzma")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZSTD" "${zstd.src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_QOI" "${qoi.src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_WEBP" "${libwebp.src}")
+      (lib.cmakeFeature "CRYPTOPP_SOURCES" "${cryptopp.src}")
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_BZIP2" "/build/bzip2")
+      (lib.cmakeFeature "BZIP2_SOURCE_DIR" "/build/bzip2")
+      (lib.cmakeFeature "CPACK_GENERATOR" "DEB")
+      (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+      # hack to point sourcepp's includes correctly (1/2)
+      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I/build/include")
+    ]
+    ++ lib.optional enableLto (lib.cmakeBool "VPKEDIT_USE_LTO" true);
 
-  patches = [
-    ./patches/fix-config-and-i18n-paths.patch
-    ./patches/fix-installer-cmake.patch
-    ./patches/fix-miniz-cmake-dirs.patch
-    ./patches/fix-qquaternion-include.patch
-  ];
+  doInstallCheck = true;
+
+  postPatch =
+    with finalAttrs;
+    let
+      VPKEDIT_NIX_LIBDIR = "${builtins.placeholder "out"}/lib/";
+    in
+    # fix the search path for the core plugins to be nix-compliant
+    ''
+      substituteInPlace /build/source/src/gui/utility/PluginFinder.cpp \
+        --replace-fail \
+        'pluginLocations << "/usr/" VPKEDIT_LIBDIR "/" + QString{PROJECT_NAME.data()};' \
+        "pluginLocations << \"${VPKEDIT_NIX_LIBDIR}\" + QString{PROJECT_NAME.data()};"
+    ''
+    # apply a patch that prevents CMake errors when using nixpkgs' bzip2. needed as it's expecting the
+    # gitlab src and nixpkgs packages the sourcware src
+    + ''
+      mkdir -p /build/minizip-ng
+      cp -r ${minizip-ng-src}/* /build/minizip-ng
+      patch -i ${./minizip-ng-bzip2-fix.patch} -p1 /build/minizip-ng/CMakeLists.txt
+    '';
+
+  preConfigure =
+    # these have tarball sources, so we need to extract them out like this to avoid CMake erroring with
+    # `add_subdirectory given source "${path/to/source}.tar.xz" which is not an existing directory.`
+    ''
+      mkdir -p /build/{liblzma,bzip2}
+      tar -Jxf ${xz.src} -C /build/liblzma --strip-components=1
+      tar -zxf ${bzip2.src} -C /build/bzip2 --strip-components=1
+    ''
+    # hack to point sourcepp's includes correctly (2/2)
+    + ''
+      mkdir -p /build/include
+      cp -r ${cryptopp.src} /build/include/cryptopp
+    '';
 
-  postInstall = ''
-    mkdir -p $out/lib/vpkedit/i18n
-    mv *.qm $out/lib/vpkedit/i18n
-    substituteInPlace $out/share/applications/vpkedit.desktop \
-      --replace-fail "/opt/vpkedit/vpkedit" "vpkedit"
+  # temporary wrapper to fix GUI failing to initialize on Wayland, see
+  # * https://github.com/craftablescience/VPKEdit/issues/292
+  # * https://github.com/craftablescience/VPKEdit/issues/304#issuecomment-4076336179
+  postInstall = lib.optionalString wrapGui ''
+    wrapProgram $out/bin/vpkedit --prefix QT_QPA_PLATFORM : xcb
   '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+
   versionCheckProgram = "${placeholder "out"}/bin/vpkeditcli";
-  doInstallCheck = true;
 
   meta = {
     description = "CLI/GUI tool to create, read, and write several pack file formats";
@@ -136,7 +163,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "vpkeditcli";
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ srp ];
-    changelog = "https://github.com/craftablescience/VPKEdit/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      srp
+      smudgebun
+    ];
+    changelog = "https://github.com/craftablescience/VPKEdit/releases/tag/v${finalAttrs.src.tag}";
   };
 })
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch b/pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch
deleted file mode 100644
index bfdbb1bf61f0..000000000000
--- a/pkgs/by-name/vp/vpkedit/patches/fix-config-and-i18n-paths.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/src/gui/Main.cpp
-+++ b/src/gui/Main.cpp
-@@ -28,7 +28,8 @@
- 
- 	std::unique_ptr<QSettings> options;
- 	if (Options::isStandalone()) {
--		auto configPath = QApplication::applicationDirPath() + "/config.ini";
-+		QString defaultConfigPath = qEnvironmentVariable("HOME") + "/.config/vpkedit";
-+		auto configPath = qEnvironmentVariable("XDG_CONFIG_HOME", defaultConfigPath) + "/vpkedit/config.ini";
- 		options = std::make_unique<QSettings>(configPath, QSettings::Format::IniFormat);
- 	} else {
- 		options = std::make_unique<QSettings>();
-@@ -42,7 +43,7 @@
- 		QCoreApplication::installTranslator(&translatorQtBase);
- 	}
- 	QTranslator translator;
--	if (translator.load(locale, PROJECT_NAME.data(), "_", ":/i18n")) {
-+	if (translator.load(locale, PROJECT_NAME.data(), "_", QApplication::applicationDirPath() + "/../lib/vpkedit/i18n")) {
- 		QCoreApplication::installTranslator(&translator);
- 	}
- 
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch b/pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch
deleted file mode 100644
index a076e0e08a1f..000000000000
--- a/pkgs/by-name/vp/vpkedit/patches/fix-installer-cmake.patch
+++ /dev/null
@@ -1,162 +0,0 @@
---- a/src/installer/_installer.cmake
-+++ b/src/installer/_installer.cmake
-@@ -1,120 +1,40 @@
- # Set up install rules
- install(TARGETS ${PROJECT_NAME}cli
--        DESTINATION .)
-+	DESTINATION "bin")
- 
- install(TARGETS ${PROJECT_NAME}
--        DESTINATION .)
-+	DESTINATION "bin")
- 
- install(FILES
-         "${CMAKE_CURRENT_SOURCE_DIR}/CREDITS.md"
-         "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE"
--        "${CMAKE_CURRENT_LIST_DIR}/.nonportable"
--        DESTINATION .)
-+	DESTINATION "share/licenses/${PROJECT_NAME}")
- 
- foreach(${PROJECT_NAME}_QTBASE_TRANSLATION IN LISTS ${PROJECT_NAME}_QTBASE_TRANSLATIONS)
-     install(FILES "${${PROJECT_NAME}_QTBASE_TRANSLATION}"
--            DESTINATION i18n)
-+	    DESTINATION "lib/${PROJECT_NAME}/i18n")
- endforeach()
- 
--if(WIN32)
--    install(IMPORTED_RUNTIME_ARTIFACTS
--            Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::OpenGL Qt6::OpenGLWidgets Qt6::Svg
--            RUNTIME DESTINATION .
--            LIBRARY DESTINATION .)
--
--    install(FILES "${QT_BASEDIR}/bin/opengl32sw.dll"
--            DESTINATION .)
--
--    install(FILES "${QT_BASEDIR}/plugins/imageformats/qwebp${QT_LIB_SUFFIX}.dll"
--            DESTINATION imageformats)
--
--    install(FILES "${QT_BASEDIR}/plugins/platforms/qwindows${QT_LIB_SUFFIX}.dll"
--            DESTINATION platforms)
--
--    install(FILES "${QT_BASEDIR}/plugins/styles/qwindowsvistastyle${QT_LIB_SUFFIX}.dll"
--            DESTINATION styles)
--
--    install(FILES
--            "${QT_BASEDIR}/plugins/tls/qcertonlybackend${QT_LIB_SUFFIX}.dll"
--            "${QT_BASEDIR}/plugins/tls/qschannelbackend${QT_LIB_SUFFIX}.dll"
--            DESTINATION tls)
--
--    # NSIS install commands
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/win/InstallCommands.nsh.in"
--            "${CMAKE_CURRENT_LIST_DIR}/win/generated/InstallCommands.nsh"
--            @ONLY)
--
--    # NSIS uninstall commands
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/win/UninstallCommands.nsh.in"
--            "${CMAKE_CURRENT_LIST_DIR}/win/generated/UninstallCommands.nsh"
--            @ONLY)
--elseif(UNIX)
--    if (DEFINED QT_BASEDIR)
--        # If this is a custom install, we've copied the Qt libraries to the build directory and done special fixups
--        install(FILES
--                "${CMAKE_BINARY_DIR}/libQt6Core.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Gui.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Widgets.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Network.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6OpenGL.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6OpenGLWidgets.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6Svg.so.6"
--
--                # Required by plugins
--                "${CMAKE_BINARY_DIR}/libicudata.so.56"
--                "${CMAKE_BINARY_DIR}/libicui18n.so.56"
--                "${CMAKE_BINARY_DIR}/libicuuc.so.56"
--                "${CMAKE_BINARY_DIR}/libQt6DBus.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6EglFSDeviceIntegration.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6EglFsKmsSupport.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6WaylandClient.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6WaylandEglClientHwIntegration.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6WlShellIntegration.so.6"
--                "${CMAKE_BINARY_DIR}/libQt6XcbQpa.so.6"
--                DESTINATION .)
--
--        install(DIRECTORY
--                "${CMAKE_BINARY_DIR}/egldeviceintegrations"
--                "${CMAKE_BINARY_DIR}/imageformats"
--                "${CMAKE_BINARY_DIR}/platforminputcontexts"
--                "${CMAKE_BINARY_DIR}/platforms"
--                "${CMAKE_BINARY_DIR}/platformthemes"
--                "${CMAKE_BINARY_DIR}/tls"
--                "${CMAKE_BINARY_DIR}/wayland-decoration-client"
--                "${CMAKE_BINARY_DIR}/wayland-graphics-integration-client"
--                "${CMAKE_BINARY_DIR}/wayland-shell-integration"
--                "${CMAKE_BINARY_DIR}/xcbglintegrations"
--                DESTINATION .)
--    else()
--        install(IMPORTED_RUNTIME_ARTIFACTS
--                Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::OpenGL Qt6::OpenGLWidgets Qt6::Svg
--                RUNTIME DESTINATION .
--                LIBRARY DESTINATION .)
--    endif()
--
--    # Desktop file
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/linux/desktop.in"
--            "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop"
--            DESTINATION "/usr/share/applications/")
--    install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
--            DESTINATION "/usr/share/pixmaps/"
--            RENAME "${PROJECT_NAME}.png")
--
--    # MIME type info
--    configure_file(
--            "${CMAKE_CURRENT_LIST_DIR}/linux/mime-type.xml.in"
--            "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml"
--            DESTINATION "/usr/share/mime/packages/"
--            RENAME "${PROJECT_NAME}.xml")
--    install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
--            DESTINATION "/usr/share/icons/hicolor/128x128/mimetypes/"
--            RENAME "application-x-vpkedit.png")
--endif()
-+# Desktop file
-+configure_file(
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/desktop.in"
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop")
-+install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}.desktop"
-+        DESTINATION "share/applications/")
-+install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
-+        DESTINATION "share/pixmaps/"
-+        RENAME "${PROJECT_NAME}.png")
-+
-+# MIME type info
-+configure_file(
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/mime-type.xml.in"
-+        "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml")
-+install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/mime-type.xml"
-+        DESTINATION "share/mime/packages/"
-+        RENAME "${PROJECT_NAME}.xml")
-+install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
-+        DESTINATION "share/icons/hicolor/128x128/mimetypes/"
-+        RENAME "application-x-vpkedit.png")
- 
- # CPack stuff
- set(CPACK_PACKAGE_NAME ${PROJECT_NAME_PRETTY})
-@@ -154,14 +74,5 @@
-     set(CPACK_PACKAGING_INSTALL_PREFIX "/opt/${PROJECT_NAME}")
-     set(CPACK_DEBIAN_PACKAGE_DEPENDS "libxcb-cursor0")
-     set(CPACK_DEBIAN_COMPRESSION_TYPE "zstd")
--
--    # Add symlinks so it can be ran from anywhere
--    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}cli)")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}cli"
--            DESTINATION "/usr/bin")
--
--    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME} ${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME})")
--    install(FILES "${CMAKE_CURRENT_LIST_DIR}/linux/generated/${PROJECT_NAME}"
--            DESTINATION "/usr/bin")
- endif()
- include(CPack)
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch b/pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch
deleted file mode 100644
index 456065b7843f..000000000000
--- a/pkgs/by-name/vp/vpkedit/patches/fix-miniz-cmake-dirs.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/src/shared/thirdparty/sourcepp/ext/miniz/miniz.pc.in
-+++ b/src/shared/thirdparty/sourcepp/ext/miniz/miniz.pc.in
-@@ -1,13 +1,12 @@
--prefix=@CMAKE_INSTALL_PREFIX@
--exec_prefix=${prefix}
--libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/@PROJECT_NAME@
--
--Name: @PROJECT_NAME@
--Description: @PROJECT_DESCRIPTION@
--Version: @MINIZ_VERSION@
--URL: @PROJECT_HOMEPAGE_URL@
--
--Requires:
--Libs: -L${libdir} -lminiz
--Cflags: -I${includedir}
-+prefix=@CMAKE_INSTALL_PREFIX@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@/@PROJECT_NAME@
-+
-+Name: @PROJECT_NAME@
-+Description: @PROJECT_DESCRIPTION@
-+Version: @MINIZ_VERSION@
-+URL: @PROJECT_HOMEPAGE_URL@
-+
-+Requires:
-+Libs: -L${libdir} -lminiz
-+Cflags: -I${includedir}
diff --git a/pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch b/pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch
deleted file mode 100644
index f62707e7b24e..000000000000
--- a/pkgs/by-name/vp/vpkedit/patches/fix-qquaternion-include.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/src/gui/previews/MDLPreview.h
-+++ b/src/gui/previews/MDLPreview.h
-@@ -1,6 +1,7 @@
- #pragma once
-
- #include <QOpenGLWidget>
-+#include <QQuaternion>
-
- #include "../FileViewer.h"
-
