From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/56] fluxer-server: move to by-name/
Date: Wed, 14 Oct 2026 17:11:05 +0000
Message-ID: <574069.patch.d51d7bb61b3b@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/d51d7bb61b3bcdec7f7f3526fdc1338a165f5284
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-server/package.nix | 367 ++++++++++++++++++++++
 pkgs/by-name/fl/fluxer-server/pin.json    |  14 +
 pkgs/by-name/fl/fluxer-server/update.py   | 235 ++++++++++++++
 pkgs/servers/web-apps/fluxer/default.nix  | 367 ----------------------
 pkgs/servers/web-apps/fluxer/pin.json     |  14 -
 pkgs/servers/web-apps/fluxer/update.py    | 235 --------------
 pkgs/top-level/all-packages.nix           |   2 -
 7 files changed, 616 insertions(+), 618 deletions(-)
 create mode 100644 pkgs/by-name/fl/fluxer-server/package.nix
 create mode 100644 pkgs/by-name/fl/fluxer-server/pin.json
 create mode 100755 pkgs/by-name/fl/fluxer-server/update.py
 delete mode 100644 pkgs/servers/web-apps/fluxer/default.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/pin.json
 delete mode 100755 pkgs/servers/web-apps/fluxer/update.py

diff --git a/pkgs/by-name/fl/fluxer-server/package.nix b/pkgs/by-name/fl/fluxer-server/package.nix
new file mode 100644
index 000000000000..0840e1a78f9c
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-server/package.nix
@@ -0,0 +1,367 @@
+{
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  fetchCrate,
+  buildWasmBindgenCli,
+  lib,
+  tailwindcss_4,
+  pkg-config,
+  vips,
+  libheif,
+  nasm,
+  yasm,
+  jemalloc,
+  zlib,
+  ffmpeg-headless,
+  lcms2,
+  libwebp,
+  libyuv,
+  libde265,
+  dav1d,
+  libaom,
+  zstd,
+  coreutils,
+  gawk,
+  git,
+  bash,
+  nodejs_26,
+  pnpm_11,
+  pnpmConfigHook,
+  beamMinimal28Packages,
+  rustc,
+  cargo,
+  clang,
+  lld,
+  brotli,
+  makeWrapper,
+  runCommand,
+  fetchPnpmDeps,
+  fluxerHashes ? lib.importJSON ./pin.json,
+}:
+let
+  # build tools
+  nodejs = nodejs_26;
+  pnpm = pnpm_11.override { nodejs-slim = nodejs; };
+  beamPackages = beamMinimal28Packages;
+  zstdStatic = zstd.override { enableStatic = true; };
+  wasm-bindgen-cli = buildWasmBindgenCli rec {
+    src = fetchCrate {
+      pname = "wasm-bindgen-cli";
+      version = "0.2.128";
+      hash = "sha256-a7lcXJnnZkYReja+iUO7NqqrWyv3toxnUgQb8s4IS5s=";
+    };
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit src;
+      inherit (src) pname version;
+      hash = "sha256-R1Tas33Ursy8kqsxguAkG0ZhNed2n5uFTAhw1l2qlLY=";
+    };
+  };
+
+  # cargo deps
+  copyCargoDeps =
+    deps:
+    ''cp -r --no-clobber --no-preserve=mode "${deps}/source-registry-0/." "$out/source-registry-0/"'';
+  mergeCargoDeps =
+    # merge several `fetchCargoVendor` derivations into one store
+    # the primary (`root-dep`) derivation also provides the Cargo.lock that cargoDeps expects
+    root-dep: extra-dep-list:
+    runCommand "merge-vendor-deps" { } ''
+      mkdir -p $out
+
+      cp -r --no-preserve=mode "${root-dep}/." "$out/"
+
+      ${lib.join "\n" (lib.map copyCargoDeps extra-dep-list)}
+    '';
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    inherit (fluxerHashes) rev hash;
+  };
+  cargoPrimaryDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (fluxerHashes.cargo) hash;
+  };
+  cargoLibFluxcoreDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = fluxerHashes.cargo.libFluxcore;
+    sourceRoot = "${src.name}/fluxer_app/rust/libfluxcore";
+  };
+  cargoLibFluxwebpDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = fluxerHashes.cargo.libFluxwebp;
+    sourceRoot = "${src.name}/fluxer_app/rust/libfluxwebp";
+  };
+  cargoLibGuildMemberListNifDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = fluxerHashes.cargo.libGuildMemberListNif;
+    sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
+  };
+  cargoLibMarkdownPlaintextNifDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = fluxerHashes.cargo.libPushMarkdownPlaintext;
+    sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
+  };
+  cargoDeps = mergeCargoDeps cargoPrimaryDeps [
+    cargoLibFluxcoreDeps
+    cargoLibFluxwebpDeps
+    cargoLibGuildMemberListNifDeps
+    cargoLibMarkdownPlaintextNifDeps
+  ];
+
+  # hooks
+  adminPostInstallHook = ''
+    mv $out/bin/fluxer_admin $out/bin/fluxer-admin
+  '';
+  apiPostBuildHook = ''
+    pnpm --filter fluxer_api run build
+  '';
+  apiPostInstallHook = ''
+    mkdir -p $out/lib/fluxer-api-deps
+
+    pnpm config set --location=project injectWorkspacePackages true
+    pnpm deploy \
+      --filter=fluxer_api \
+      --prod \
+      $out/lib/fluxer-api
+
+    mkdir -p $out/lib/fluxer-api
+    cp -r fluxer_api/dist $out/lib/fluxer-api/dist
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api \
+      --add-flags "$out/lib/fluxer-api/dist/AppEntrypoint.js"
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api-worker \
+      --add-flags "$out/lib/fluxer-api/dist/WorkerEntrypoint.js"
+  '';
+  appProxyPostPatchHook = ''
+    patchShebangs --build tools/ci/run.sh
+    patchShebangs --build fluxer_app_proxy/scripts/precompress_assets.sh
+  '';
+  appProxyPostBuildHook = ''
+    (
+      unset CARGO_TARGET_DIR
+      cd fluxer_app
+      pnpm build
+    )
+
+    bash fluxer_app_proxy/scripts/precompress_assets.sh fluxer_app/dist
+  '';
+  appProxyPostInstallHook = ''
+    mkdir -p $out/share/fluxer_app_proxy
+    cp -r fluxer_app/dist/* $out/share/fluxer_app_proxy
+
+    wrapProgram $out/bin/fluxer_app_proxy \
+      --set-default FLUXER_STATIC_DIR $out/share/fluxer_app_proxy
+
+    mv $out/bin/fluxer_app_proxy $out/bin/fluxer-app-proxy
+  '';
+  mediaProxyPostInstallHook = ''
+    wrapProgram $out/bin/fluxer-media-proxy \
+      --suffix LD_PRELOAD : ${jemalloc}/lib/libjemalloc.so \
+      --set-default MALLOC_CONF "background_thread:true,metadata_thp:auto,dirty_decay_ms:5000,muzzy_decay_ms:5000" \
+      --set-default VIPS_CONCURRENCY 1 \
+      --set-default VIPS_DISC_THRESHOLD 1g
+  '';
+  staticPostInstallHook = ''
+    mkdir -p $out/share/fluxer-static
+
+    cp -r fluxer_static/* $out/share/fluxer-static
+  '';
+in
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    fluxer-gateway = beamPackages.rebar3Relx {
+      pname = "fluxer-gateway";
+      inherit (finalAttrs) src version;
+
+      __structuredAttrs = true;
+
+      releaseType = "release";
+      profile = "prod";
+
+      env.REBAR_SKIP_PROJECT_PLUGINS = "1";
+
+      nativeBuildInputs = [
+        cargo
+        rustc
+        rustPlatform.cargoSetupHook
+        makeWrapper
+      ];
+
+      buildInputs = [
+        coreutils
+        gawk
+      ];
+
+      checkouts =
+        (beamPackages.fetchRebar3Deps {
+          inherit (finalAttrs) version;
+          name = "fluxer-gateway-deps-0";
+          src = "${finalAttrs.src}/fluxer_gateway";
+          sha256 = fluxerHashes.rebar;
+        }).overrideAttrs
+          (
+            final: prev: {
+              nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
+                git
+                cacert
+              ];
+              postInstall = ''
+                find $out -name .git -prune -execdir rm -r {} +
+              '';
+            }
+          );
+
+      cargoDeps = finalAttrs.cargoDeps;
+
+      postPatch = ''
+        cp fluxer_gateway/config/sys.config{.template,}
+
+        patchShebangs --build tools/ci/run.sh
+      '';
+
+      preConfigure = ''
+        cd fluxer_gateway
+      '';
+
+      postConfigure =
+        let
+          pkg = "eqwalizer_support";
+        in
+        ''
+          mv _checkouts/${pkg}/${pkg} intermediate-dir
+          rm -r _checkouts/${pkg}
+          mv intermediate-dir _checkouts/${pkg}
+
+          substituteInPlace _checkouts/ezstd/Makefile \
+            --replace-fail '@./build_deps.sh' '@${lib.getExe bash} build_deps.sh'
+
+          # Prevent ezstd from fetching and building its own zstd
+          mkdir -p _checkouts/ezstd/_build/deps/zstd/lib
+          cp ${zstd.dev}/include/*.h _checkouts/ezstd/_build/deps/zstd/lib
+          cp ${zstdStatic.out}/lib/libzstd.a _checkouts/ezstd/_build/deps/zstd/lib
+        '';
+
+      postFixup = ''
+        mv $out/bin/fluxer_gateway $out/bin/.fluxer_gateway
+
+        install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer-gateway
+        substituteInPlace $out/bin/fluxer-gateway \
+          --replace-fail "#!/usr/bin/env sh" "#!${lib.getExe bash}" \
+          --replace-fail "/opt/fluxer_gateway/bin/fluxer_gateway" "$out/bin/.fluxer_gateway"
+
+        wrapProgram $out/bin/fluxer-gateway \
+          --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
+          --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
+          --prefix PATH : "${
+            lib.makeBinPath [
+              coreutils
+              gawk
+            ]
+          }"
+      '';
+    };
+  in
+  {
+    pname = "fluxer-server";
+    inherit (fluxerHashes) version;
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "fluxerapp";
+      repo = "fluxer";
+      inherit (fluxerHashes) rev hash;
+    };
+
+    env.npm_config_nodedir = nodejs;
+    env.BUNDLE_LOCAL_ASSETS = true;
+
+    inherit cargoDeps;
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit src;
+      inherit pnpm;
+      pname = "fluxer-pnpm-deps-0";
+      fetcherVersion = 4;
+      hash = fluxerHashes.pnpm;
+    };
+
+    nativeBuildInputs = [
+      nasm
+      yasm
+      pkg-config
+      makeWrapper
+      tailwindcss_4
+      nodejs
+      pnpm
+      pnpmConfigHook
+      cargo
+      clang.cc
+      lld
+      brotli
+      wasm-bindgen-cli
+    ];
+
+    nativeCheckInputs = [
+      cacert
+    ];
+
+    buildInputs = [
+      zlib
+      vips
+      libheif
+      ffmpeg-headless
+      lcms2
+      libwebp
+      libyuv
+      libde265
+      dav1d
+      libaom
+      jemalloc
+    ];
+
+    buildFeatures = [
+      "scylla"
+    ];
+
+    postPatch = ''
+      ${appProxyPostPatchHook}
+    '';
+
+    postBuild = ''
+      ${apiPostBuildHook}
+      ${appProxyPostBuildHook}
+    '';
+
+    postInstall = ''
+      ${adminPostInstallHook}
+      ${apiPostInstallHook}
+      ${appProxyPostInstallHook}
+      ${mediaProxyPostInstallHook}
+      ${staticPostInstallHook}
+
+      cp ${fluxer-gateway}/bin/* $out/bin/
+    '';
+
+    passthru = {
+      updateScript = ./update.py;
+    };
+
+    meta = {
+      description = "Rust packages for Fluxer, a free and open source instant messaging and VoIP chat app";
+      license = with lib.licenses; [
+        agpl3Plus # fluxer
+        cc-by-40 # fluxer_app/src/media/images/i-like-food.svg
+        mit # fluxer_app/src/media/images/neko.png, fluxer_app/src/features/accessibility/components/NekoSprite.tsx
+        asl20 # fluxer_app/src/features/ui/components/icons/InboxIcon.tsx
+      ];
+      homepage = "https://github.com/fluxerapp/fluxer";
+      maintainers = [ lib.maintainers.strangeglyph ];
+
+    };
+  }
+)
diff --git a/pkgs/by-name/fl/fluxer-server/pin.json b/pkgs/by-name/fl/fluxer-server/pin.json
new file mode 100644
index 000000000000..eb94fe063d14
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-server/pin.json
@@ -0,0 +1,14 @@
+{
+  "rev": "fluxer-release@2026.1025.191336",
+  "version": "0-unstable-2026-10-25",
+  "hash": "sha256-EU0Z3W2K80xdBZwacaOEd/53trDJag0sYR7p8A0q4lo=",
+  "cargo": {
+    "hash": "sha256-mC7Y84XD1GkEPvrQi2sTit3HMRObsDIryfSPmwhf69A=",
+    "libFluxcore": "sha256-n9hA0WaUyYpXV9ply8QwUgq4NvmBERIebrfzz2lCd/A=",
+    "libFluxwebp": "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=",
+    "libGuildMemberListNif": "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=",
+    "libPushMarkdownPlaintext": "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM="
+  },
+  "pnpm": "sha256-NfBDIaBes9qyqRfdTWYwW1bpSn8gqDnCW7y0ycQ2088=",
+  "rebar": "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI="
+}
diff --git a/pkgs/by-name/fl/fluxer-server/update.py b/pkgs/by-name/fl/fluxer-server/update.py
new file mode 100755
index 000000000000..e6db4d9792c5
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-server/update.py
@@ -0,0 +1,235 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 python3.pkgs.semver nix-prefetch-github
+from urllib.request import Request, urlopen
+import dataclasses
+import subprocess
+import os.path
+import semver
+from typing import (
+    Optional,
+    Dict,
+    List,
+)
+import json
+import os
+import sys
+import argparse
+
+SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
+NIXPKGS = os.path.abspath(os.path.join(SCRIPT_DIR, "../../../../"))
+
+
+OWNER = "fluxerapp"
+REPO = "fluxer"
+
+@dataclasses.dataclass
+class CargoPin:
+    hash: str = ""
+    libFluxcore: str = ""
+    libFluxwebp: str = ""
+    libGuildMemberListNif: str = ""
+    libPushMarkdownPlaintext: str = ""
+
+@dataclasses.dataclass
+class Pin:
+    owner: str
+    repo: str
+    filename: str
+
+    rev: str
+    version: str
+    hash: str
+    cargo: CargoPin
+    pnpm: str = ""
+    rebar: str = ""
+
+
+    def write(self) -> None:
+        if not self.filename:
+            raise ValueError("No filename set")
+
+        with open(self.filename, "w") as fd:
+            pin = dataclasses.asdict(self)
+            del pin["filename"]
+            del pin["owner"]
+            del pin["repo"]
+            json.dump(pin, fd, indent=2)
+            fd.write("\n")
+
+    def get_fod_hash_from_expr(self, expr):
+        """
+        Builds `expr` and scans the output for the fod hash mismatch,
+        then returns the actual hash.
+
+        Panics if the build succeeds or no correct hash was reported.
+        """
+
+        proc = subprocess.run(["nix-build", "-I", NIXPKGS, "-E", expr], stderr=subprocess.PIPE)
+        if proc.returncode != 1:
+            raise ValueError("Expected nix-build to fail")
+
+        # Iterate list in reverse order so we get the "got:" line early
+        stderr = proc.stderr.decode()
+        for line in stderr.split("\n")[::-1]:
+            cols = line.split()
+            if cols and cols[0] == "got:":
+                print(f"-> {cols[1]}")
+                return cols[1]
+
+        print(stderr)
+        raise ValueError("No fixed output hash found")
+
+    def get_fod_hash_cargo(self, src_root):
+        print(f"Getting fod hash for cargo deps at rev '{self.rev}' and root '{src_root}'")
+
+        expr = f"""
+            with import <nixpkgs> {{}};
+            rustPlatform.fetchCargoVendor rec {{
+                src = fetchFromGitHub {{
+                    owner = "{self.owner}";
+                    repo = "{self.repo}";
+                    rev = "{self.rev}";
+                    hash = "{self.hash}";
+                }};
+                hash = "";
+                sourceRoot = "${{src.name}}/{src_root}";
+            }}
+        """
+
+        return self.get_fod_hash_from_expr(expr)
+
+    def get_fod_hash_pnpm(self):
+        print(f"Getting fod hash for pnpm deps at rev '{self.rev}'")
+
+        expr = f"""
+            with import <nixpkgs> {{}};
+            fetchPnpmDeps {{
+                pname = "{self.repo}-prefetch";
+                version = "0";
+                src = fetchFromGitHub {{
+                    owner = "{self.owner}";
+                    repo = "{self.repo}";
+                    rev = "{self.rev}";
+                    hash = "{self.hash}";
+                }};
+                inherit pnpm;
+                fetcherVersion = 4;
+                hash = "";
+            }}
+        """
+
+        return self.get_fod_hash_from_expr(expr)
+
+    def get_fod_hash_rebar(self, path):
+        print(f"Getting fod hash for rebar deps at rev '{self.rev}' and path '{path}'")
+
+        expr = f"""
+            with import <nixpkgs> {{}};
+            (beamPackages.fetchRebar3Deps {{
+                name = "{self.repo}-prefetch";
+                version = "0";
+                src = "${{fetchFromGitHub {{
+                    owner = "{self.owner}";
+                    repo = "{self.repo}";
+                    rev = "{self.rev}";
+                    hash = "{self.hash}";
+                }}}}/{path}";
+                sha256 = "";
+            }}).overrideAttrs
+                (
+                    final: prev: {{
+                    nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
+                        git
+                        cacert
+                    ];
+                    postInstall = ''
+                        find $out -name .git -prune -execdir rm -r {{}} +
+                    '';
+                    }}
+                )
+        """
+
+        return self.get_fod_hash_from_expr(expr)
+
+
+
+def github_get(path: str) -> Dict:
+    """Send a GET request to GitHub, optionally adding GITHUB_TOKEN auth header"""
+    url = f"https://api.github.com/{path.lstrip('/')}"
+    print(f"Retrieving {url}")
+
+    req = Request(url)
+
+    if "GITHUB_TOKEN" in os.environ:
+        req.add_header("authorization", f"Bearer {os.environ['GITHUB_TOKEN']}")
+
+    with urlopen(req) as resp:
+        return json.loads(resp.read())
+
+
+def get_latest_release(owner: str, repo: str) -> str:
+    return github_get(f"/repos/{owner}/{repo}/releases/latest")["tag_name"]
+
+
+def prefetch_github(owner: str, repo: str, rev: str) -> str:
+    """Prefetch GitHub rev and return SRI hash"""
+    print(f"Prefetching {owner}/{repo}({rev})")
+
+    proc = subprocess.run(
+        ["nix-prefetch-github", owner, repo, "--rev", rev, "--fetch-submodules"],
+        check=True,
+        stdout=subprocess.PIPE,
+    )
+
+    return json.loads(proc.stdout)["hash"]
+
+
+
+if __name__ == "__main__":
+    parser = argparse.ArgumentParser(
+        prog="update.py",
+        description="Prefetches hashes for a specific fluxer revision"
+    )
+    parser.add_argument("--rev",
+                        help="revision to prefetch (defaults to latest release)")
+    parser.add_argument("--stdout",
+                        action="store_true",
+                        default=False,
+                        help="write pin info to stdout instead of file")
+
+    results = parser.parse_args()
+    if help in results:
+        parser.print_help()
+        sys.exit(0)
+
+    if not results.rev:
+        rev = get_latest_release(OWNER, REPO)
+        # Tag style: sub-service@yyyy.mdd.hhmmss
+        [year, monthday, _] = rev.split("@")[1].split(".")
+        month = monthday[:-2]
+        day = monthday[-2:]
+        version = f"0-unstable-{year}-{month:>02}-{day}"
+    else:
+        rev = results.rev
+        version = "change-me"
+
+    hash = prefetch_github(OWNER, REPO, rev)
+    pin = Pin(rev=rev,
+              hash=hash,
+              version=version,
+              owner=OWNER,
+              repo=REPO,
+              cargo=CargoPin(),
+              filename=os.path.join(SCRIPT_DIR, "pin.json"))
+
+    pin.cargo.hash = pin.get_fod_hash_cargo("")
+    pin.cargo.libFluxcore = pin.get_fod_hash_cargo("fluxer_app/rust/libfluxcore")
+    pin.cargo.libFluxwebp = pin.get_fod_hash_cargo("fluxer_app/rust/libfluxwebp")
+    pin.cargo.libGuildMemberListNif = pin.get_fod_hash_cargo("fluxer_gateway/native/guild_member_list_oset_nif")
+    pin.cargo.libPushMarkdownPlaintext = pin.get_fod_hash_cargo("fluxer_gateway/native/push_markdown_plaintext_nif")
+
+    pin.pnpm = pin.get_fod_hash_pnpm()
+
+    pin.rebar = pin.get_fod_hash_rebar("fluxer_gateway")
+
+    pin.write()
diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
deleted file mode 100644
index 0840e1a78f9c..000000000000
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ /dev/null
@@ -1,367 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  fetchCrate,
-  buildWasmBindgenCli,
-  lib,
-  tailwindcss_4,
-  pkg-config,
-  vips,
-  libheif,
-  nasm,
-  yasm,
-  jemalloc,
-  zlib,
-  ffmpeg-headless,
-  lcms2,
-  libwebp,
-  libyuv,
-  libde265,
-  dav1d,
-  libaom,
-  zstd,
-  coreutils,
-  gawk,
-  git,
-  bash,
-  nodejs_26,
-  pnpm_11,
-  pnpmConfigHook,
-  beamMinimal28Packages,
-  rustc,
-  cargo,
-  clang,
-  lld,
-  brotli,
-  makeWrapper,
-  runCommand,
-  fetchPnpmDeps,
-  fluxerHashes ? lib.importJSON ./pin.json,
-}:
-let
-  # build tools
-  nodejs = nodejs_26;
-  pnpm = pnpm_11.override { nodejs-slim = nodejs; };
-  beamPackages = beamMinimal28Packages;
-  zstdStatic = zstd.override { enableStatic = true; };
-  wasm-bindgen-cli = buildWasmBindgenCli rec {
-    src = fetchCrate {
-      pname = "wasm-bindgen-cli";
-      version = "0.2.128";
-      hash = "sha256-a7lcXJnnZkYReja+iUO7NqqrWyv3toxnUgQb8s4IS5s=";
-    };
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit src;
-      inherit (src) pname version;
-      hash = "sha256-R1Tas33Ursy8kqsxguAkG0ZhNed2n5uFTAhw1l2qlLY=";
-    };
-  };
-
-  # cargo deps
-  copyCargoDeps =
-    deps:
-    ''cp -r --no-clobber --no-preserve=mode "${deps}/source-registry-0/." "$out/source-registry-0/"'';
-  mergeCargoDeps =
-    # merge several `fetchCargoVendor` derivations into one store
-    # the primary (`root-dep`) derivation also provides the Cargo.lock that cargoDeps expects
-    root-dep: extra-dep-list:
-    runCommand "merge-vendor-deps" { } ''
-      mkdir -p $out
-
-      cp -r --no-preserve=mode "${root-dep}/." "$out/"
-
-      ${lib.join "\n" (lib.map copyCargoDeps extra-dep-list)}
-    '';
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-  cargoPrimaryDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    inherit (fluxerHashes.cargo) hash;
-  };
-  cargoLibFluxcoreDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    hash = fluxerHashes.cargo.libFluxcore;
-    sourceRoot = "${src.name}/fluxer_app/rust/libfluxcore";
-  };
-  cargoLibFluxwebpDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    hash = fluxerHashes.cargo.libFluxwebp;
-    sourceRoot = "${src.name}/fluxer_app/rust/libfluxwebp";
-  };
-  cargoLibGuildMemberListNifDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    hash = fluxerHashes.cargo.libGuildMemberListNif;
-    sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
-  };
-  cargoLibMarkdownPlaintextNifDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    hash = fluxerHashes.cargo.libPushMarkdownPlaintext;
-    sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
-  };
-  cargoDeps = mergeCargoDeps cargoPrimaryDeps [
-    cargoLibFluxcoreDeps
-    cargoLibFluxwebpDeps
-    cargoLibGuildMemberListNifDeps
-    cargoLibMarkdownPlaintextNifDeps
-  ];
-
-  # hooks
-  adminPostInstallHook = ''
-    mv $out/bin/fluxer_admin $out/bin/fluxer-admin
-  '';
-  apiPostBuildHook = ''
-    pnpm --filter fluxer_api run build
-  '';
-  apiPostInstallHook = ''
-    mkdir -p $out/lib/fluxer-api-deps
-
-    pnpm config set --location=project injectWorkspacePackages true
-    pnpm deploy \
-      --filter=fluxer_api \
-      --prod \
-      $out/lib/fluxer-api
-
-    mkdir -p $out/lib/fluxer-api
-    cp -r fluxer_api/dist $out/lib/fluxer-api/dist
-
-    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api \
-      --add-flags "$out/lib/fluxer-api/dist/AppEntrypoint.js"
-
-    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api-worker \
-      --add-flags "$out/lib/fluxer-api/dist/WorkerEntrypoint.js"
-  '';
-  appProxyPostPatchHook = ''
-    patchShebangs --build tools/ci/run.sh
-    patchShebangs --build fluxer_app_proxy/scripts/precompress_assets.sh
-  '';
-  appProxyPostBuildHook = ''
-    (
-      unset CARGO_TARGET_DIR
-      cd fluxer_app
-      pnpm build
-    )
-
-    bash fluxer_app_proxy/scripts/precompress_assets.sh fluxer_app/dist
-  '';
-  appProxyPostInstallHook = ''
-    mkdir -p $out/share/fluxer_app_proxy
-    cp -r fluxer_app/dist/* $out/share/fluxer_app_proxy
-
-    wrapProgram $out/bin/fluxer_app_proxy \
-      --set-default FLUXER_STATIC_DIR $out/share/fluxer_app_proxy
-
-    mv $out/bin/fluxer_app_proxy $out/bin/fluxer-app-proxy
-  '';
-  mediaProxyPostInstallHook = ''
-    wrapProgram $out/bin/fluxer-media-proxy \
-      --suffix LD_PRELOAD : ${jemalloc}/lib/libjemalloc.so \
-      --set-default MALLOC_CONF "background_thread:true,metadata_thp:auto,dirty_decay_ms:5000,muzzy_decay_ms:5000" \
-      --set-default VIPS_CONCURRENCY 1 \
-      --set-default VIPS_DISC_THRESHOLD 1g
-  '';
-  staticPostInstallHook = ''
-    mkdir -p $out/share/fluxer-static
-
-    cp -r fluxer_static/* $out/share/fluxer-static
-  '';
-in
-rustPlatform.buildRustPackage (
-  finalAttrs:
-  let
-    fluxer-gateway = beamPackages.rebar3Relx {
-      pname = "fluxer-gateway";
-      inherit (finalAttrs) src version;
-
-      __structuredAttrs = true;
-
-      releaseType = "release";
-      profile = "prod";
-
-      env.REBAR_SKIP_PROJECT_PLUGINS = "1";
-
-      nativeBuildInputs = [
-        cargo
-        rustc
-        rustPlatform.cargoSetupHook
-        makeWrapper
-      ];
-
-      buildInputs = [
-        coreutils
-        gawk
-      ];
-
-      checkouts =
-        (beamPackages.fetchRebar3Deps {
-          inherit (finalAttrs) version;
-          name = "fluxer-gateway-deps-0";
-          src = "${finalAttrs.src}/fluxer_gateway";
-          sha256 = fluxerHashes.rebar;
-        }).overrideAttrs
-          (
-            final: prev: {
-              nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
-                git
-                cacert
-              ];
-              postInstall = ''
-                find $out -name .git -prune -execdir rm -r {} +
-              '';
-            }
-          );
-
-      cargoDeps = finalAttrs.cargoDeps;
-
-      postPatch = ''
-        cp fluxer_gateway/config/sys.config{.template,}
-
-        patchShebangs --build tools/ci/run.sh
-      '';
-
-      preConfigure = ''
-        cd fluxer_gateway
-      '';
-
-      postConfigure =
-        let
-          pkg = "eqwalizer_support";
-        in
-        ''
-          mv _checkouts/${pkg}/${pkg} intermediate-dir
-          rm -r _checkouts/${pkg}
-          mv intermediate-dir _checkouts/${pkg}
-
-          substituteInPlace _checkouts/ezstd/Makefile \
-            --replace-fail '@./build_deps.sh' '@${lib.getExe bash} build_deps.sh'
-
-          # Prevent ezstd from fetching and building its own zstd
-          mkdir -p _checkouts/ezstd/_build/deps/zstd/lib
-          cp ${zstd.dev}/include/*.h _checkouts/ezstd/_build/deps/zstd/lib
-          cp ${zstdStatic.out}/lib/libzstd.a _checkouts/ezstd/_build/deps/zstd/lib
-        '';
-
-      postFixup = ''
-        mv $out/bin/fluxer_gateway $out/bin/.fluxer_gateway
-
-        install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer-gateway
-        substituteInPlace $out/bin/fluxer-gateway \
-          --replace-fail "#!/usr/bin/env sh" "#!${lib.getExe bash}" \
-          --replace-fail "/opt/fluxer_gateway/bin/fluxer_gateway" "$out/bin/.fluxer_gateway"
-
-        wrapProgram $out/bin/fluxer-gateway \
-          --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
-          --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
-          --prefix PATH : "${
-            lib.makeBinPath [
-              coreutils
-              gawk
-            ]
-          }"
-      '';
-    };
-  in
-  {
-    pname = "fluxer-server";
-    inherit (fluxerHashes) version;
-
-    __structuredAttrs = true;
-
-    src = fetchFromGitHub {
-      owner = "fluxerapp";
-      repo = "fluxer";
-      inherit (fluxerHashes) rev hash;
-    };
-
-    env.npm_config_nodedir = nodejs;
-    env.BUNDLE_LOCAL_ASSETS = true;
-
-    inherit cargoDeps;
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit src;
-      inherit pnpm;
-      pname = "fluxer-pnpm-deps-0";
-      fetcherVersion = 4;
-      hash = fluxerHashes.pnpm;
-    };
-
-    nativeBuildInputs = [
-      nasm
-      yasm
-      pkg-config
-      makeWrapper
-      tailwindcss_4
-      nodejs
-      pnpm
-      pnpmConfigHook
-      cargo
-      clang.cc
-      lld
-      brotli
-      wasm-bindgen-cli
-    ];
-
-    nativeCheckInputs = [
-      cacert
-    ];
-
-    buildInputs = [
-      zlib
-      vips
-      libheif
-      ffmpeg-headless
-      lcms2
-      libwebp
-      libyuv
-      libde265
-      dav1d
-      libaom
-      jemalloc
-    ];
-
-    buildFeatures = [
-      "scylla"
-    ];
-
-    postPatch = ''
-      ${appProxyPostPatchHook}
-    '';
-
-    postBuild = ''
-      ${apiPostBuildHook}
-      ${appProxyPostBuildHook}
-    '';
-
-    postInstall = ''
-      ${adminPostInstallHook}
-      ${apiPostInstallHook}
-      ${appProxyPostInstallHook}
-      ${mediaProxyPostInstallHook}
-      ${staticPostInstallHook}
-
-      cp ${fluxer-gateway}/bin/* $out/bin/
-    '';
-
-    passthru = {
-      updateScript = ./update.py;
-    };
-
-    meta = {
-      description = "Rust packages for Fluxer, a free and open source instant messaging and VoIP chat app";
-      license = with lib.licenses; [
-        agpl3Plus # fluxer
-        cc-by-40 # fluxer_app/src/media/images/i-like-food.svg
-        mit # fluxer_app/src/media/images/neko.png, fluxer_app/src/features/accessibility/components/NekoSprite.tsx
-        asl20 # fluxer_app/src/features/ui/components/icons/InboxIcon.tsx
-      ];
-      homepage = "https://github.com/fluxerapp/fluxer";
-      maintainers = [ lib.maintainers.strangeglyph ];
-
-    };
-  }
-)
diff --git a/pkgs/servers/web-apps/fluxer/pin.json b/pkgs/servers/web-apps/fluxer/pin.json
deleted file mode 100644
index eb94fe063d14..000000000000
--- a/pkgs/servers/web-apps/fluxer/pin.json
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  "rev": "fluxer-release@2026.1025.191336",
-  "version": "0-unstable-2026-10-25",
-  "hash": "sha256-EU0Z3W2K80xdBZwacaOEd/53trDJag0sYR7p8A0q4lo=",
-  "cargo": {
-    "hash": "sha256-mC7Y84XD1GkEPvrQi2sTit3HMRObsDIryfSPmwhf69A=",
-    "libFluxcore": "sha256-n9hA0WaUyYpXV9ply8QwUgq4NvmBERIebrfzz2lCd/A=",
-    "libFluxwebp": "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=",
-    "libGuildMemberListNif": "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=",
-    "libPushMarkdownPlaintext": "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM="
-  },
-  "pnpm": "sha256-NfBDIaBes9qyqRfdTWYwW1bpSn8gqDnCW7y0ycQ2088=",
-  "rebar": "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI="
-}
diff --git a/pkgs/servers/web-apps/fluxer/update.py b/pkgs/servers/web-apps/fluxer/update.py
deleted file mode 100755
index 4c0803ca7fae..000000000000
--- a/pkgs/servers/web-apps/fluxer/update.py
+++ /dev/null
@@ -1,235 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3.pkgs.semver nix-prefetch-github
-from urllib.request import Request, urlopen
-import dataclasses
-import subprocess
-import os.path
-import semver
-from typing import (
-    Optional,
-    Dict,
-    List,
-)
-import json
-import os
-import sys
-import argparse
-
-SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
-NIXPKGS = os.path.abspath(os.path.join(SCRIPT_DIR, "../../../../"))
-
-
-OWNER = "fluxerapp"
-REPO = "fluxer"
-
-@dataclasses.dataclass
-class CargoPin:
-    hash: str = ""
-    libFluxcore: str = ""
-    libFluxwebp: str = ""
-    libGuildMemberListNif: str = ""
-    libPushMarkdownPlaintext: str = ""
-
-@dataclasses.dataclass
-class Pin:
-    owner: str
-    repo: str
-    filename: str
-
-    rev: str
-    version: str
-    hash: str
-    cargo: CargoPin
-    pnpm: str = ""
-    rebar: str = ""
-
-
-    def write(self) -> None:
-        if not self.filename:
-            raise ValueError("No filename set")
-
-        with open(self.filename, "w") as fd:
-            pin = dataclasses.asdict(self)
-            del pin["filename"]
-            del pin["owner"]
-            del pin["repo"]
-            json.dump(pin, fd, indent=2)
-            fd.write("\n")
-
-    def get_fod_hash_from_expr(self, expr):
-        """
-        Builds `expr` and scans the output for the fod hash mismatch,
-        then returns the actual hash.
-
-        Panics if the build succeeds or no correct hash was reported.
-        """
-
-        proc = subprocess.run(["nix-build", "-I", NIXPKGS, "-E", expr], stderr=subprocess.PIPE)
-        if proc.returncode != 1:
-            raise ValueError("Expected nix-build to fail")
-
-        # Iterate list in reverse order so we get the "got:" line early
-        stderr = proc.stderr.decode()
-        for line in stderr.split("\n")[::-1]:
-            cols = line.split()
-            if cols and cols[0] == "got:":
-                print(f"-> {cols[1]}")
-                return cols[1]
-
-        print(stderr)
-        raise ValueError("No fixed output hash found")
-
-    def get_fod_hash_cargo(self, src_root):
-        print(f"Getting fod hash for cargo deps at rev '{self.rev}' and root '{src_root}'")
-
-        expr = f"""
-            with import <nixpkgs> {{}};
-            rustPlatform.fetchCargoVendor rec {{
-                src = fetchFromGitHub {{ 
-                    owner = "{self.owner}"; 
-                    repo = "{self.repo}"; 
-                    rev = "{self.rev}"; 
-                    hash = "{self.hash}"; 
-                }};
-                hash = "";
-                sourceRoot = "${{src.name}}/{src_root}";
-            }}
-        """
-
-        return self.get_fod_hash_from_expr(expr)
-
-    def get_fod_hash_pnpm(self):
-        print(f"Getting fod hash for pnpm deps at rev '{self.rev}'")
-
-        expr = f"""
-            with import <nixpkgs> {{}};
-            fetchPnpmDeps {{
-                pname = "{self.repo}-prefetch";
-                version = "0";
-                src = fetchFromGitHub {{ 
-                    owner = "{self.owner}"; 
-                    repo = "{self.repo}"; 
-                    rev = "{self.rev}"; 
-                    hash = "{self.hash}"; 
-                }};
-                inherit pnpm;
-                fetcherVersion = 4;
-                hash = "";
-            }}
-        """
-
-        return self.get_fod_hash_from_expr(expr)
-
-    def get_fod_hash_rebar(self, path):
-        print(f"Getting fod hash for rebar deps at rev '{self.rev}' and path '{path}'")
-
-        expr = f"""
-            with import <nixpkgs> {{}};
-            (beamPackages.fetchRebar3Deps {{
-                name = "{self.repo}-prefetch";
-                version = "0";
-                src = "${{fetchFromGitHub {{ 
-                    owner = "{self.owner}"; 
-                    repo = "{self.repo}"; 
-                    rev = "{self.rev}"; 
-                    hash = "{self.hash}"; 
-                }}}}/{path}";
-                sha256 = "";
-            }}).overrideAttrs
-                (
-                    final: prev: {{
-                    nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
-                        git
-                        cacert
-                    ];
-                    postInstall = ''
-                        find $out -name .git -prune -execdir rm -r {{}} +
-                    '';
-                    }}
-                )
-        """
-
-        return self.get_fod_hash_from_expr(expr)
-
-
-
-def github_get(path: str) -> Dict:
-    """Send a GET request to GitHub, optionally adding GITHUB_TOKEN auth header"""
-    url = f"https://api.github.com/{path.lstrip('/')}"
-    print(f"Retrieving {url}")
-
-    req = Request(url)
-
-    if "GITHUB_TOKEN" in os.environ:
-        req.add_header("authorization", f"Bearer {os.environ['GITHUB_TOKEN']}")
-
-    with urlopen(req) as resp:
-        return json.loads(resp.read())
-
-
-def get_latest_release(owner: str, repo: str) -> str:
-    return github_get(f"/repos/{owner}/{repo}/releases/latest")["tag_name"]
-
-
-def prefetch_github(owner: str, repo: str, rev: str) -> str:
-    """Prefetch GitHub rev and return SRI hash"""
-    print(f"Prefetching {owner}/{repo}({rev})")
-
-    proc = subprocess.run(
-        ["nix-prefetch-github", owner, repo, "--rev", rev, "--fetch-submodules"],
-        check=True,
-        stdout=subprocess.PIPE,
-    )
-
-    return json.loads(proc.stdout)["hash"]
-
-
-
-if __name__ == "__main__":
-    parser = argparse.ArgumentParser(
-        prog="update.py",
-        description="Prefetches hashes for a specific fluxer revision"
-    )
-    parser.add_argument("--rev", 
-                        help="revision to prefetch (defaults to latest release)")
-    parser.add_argument("--stdout", 
-                        action="store_true", 
-                        default=False, 
-                        help="write pin info to stdout instead of file")
-
-    results = parser.parse_args()
-    if help in results:
-        parser.print_help()
-        sys.exit(0)
-    
-    if not results.rev:
-        rev = get_latest_release(OWNER, REPO)
-        # Tag style: sub-service@yyyy.mdd.hhmmss
-        [year, monthday, _] = rev.split("@")[1].split(".")
-        month = monthday[:-2]
-        day = monthday[-2:]
-        version = f"0-unstable-{year}-{month:>02}-{day}"
-    else:
-        rev = results.rev
-        version = "change-me"
-
-    hash = prefetch_github(OWNER, REPO, rev)
-    pin = Pin(rev=rev, 
-              hash=hash,
-              version=version, 
-              owner=OWNER, 
-              repo=REPO, 
-              cargo=CargoPin(),
-              filename=os.path.join(SCRIPT_DIR, "pin.json"))
-    
-    pin.cargo.hash = pin.get_fod_hash_cargo("")
-    pin.cargo.libFluxcore = pin.get_fod_hash_cargo("fluxer_app/rust/libfluxcore")
-    pin.cargo.libFluxwebp = pin.get_fod_hash_cargo("fluxer_app/rust/libfluxwebp")
-    pin.cargo.libGuildMemberListNif = pin.get_fod_hash_cargo("fluxer_gateway/native/guild_member_list_oset_nif")
-    pin.cargo.libPushMarkdownPlaintext = pin.get_fod_hash_cargo("fluxer_gateway/native/push_markdown_plaintext_nif")
-
-    pin.pnpm = pin.get_fod_hash_pnpm()
-
-    pin.rebar = pin.get_fod_hash_rebar("fluxer_gateway")
-
-    pin.write()
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fae157c2455..2402ac3c720e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6855,8 +6855,6 @@ with pkgs;
   freshrss = callPackage ../servers/web-apps/freshrss { };
   freshrss-extensions = recurseIntoAttrs (callPackage ../servers/web-apps/freshrss/extensions { });
 
-  fluxer-server = callPackage ../servers/web-apps/fluxer { };
-
   grafanaPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/grafana/plugins { });
 
   inherit (callPackage ../servers/hbase { })
