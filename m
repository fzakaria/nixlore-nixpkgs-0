From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] haskell: remove accidentally committed files
Date: Sat, 21 Nov 2026 12:32:02 +0000
Message-ID: <591265.patch.f573ccdd8b91@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/f573ccdd8b9138ae998fcc1bad6a8cbd9b8c7e9f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some WIP stuff from a while ago that I haven't finished yet…
---
 .../ghc/make-ghc-bootstrap/default.nix        |  0
 .../tools/haskell/iserv-proxy/wrapper.nix     | 39 -------------------
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/make-ghc-bootstrap/default.nix
 delete mode 100644 pkgs/development/tools/haskell/iserv-proxy/wrapper.nix

diff --git a/pkgs/development/compilers/ghc/make-ghc-bootstrap/default.nix b/pkgs/development/compilers/ghc/make-ghc-bootstrap/default.nix
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/development/tools/haskell/iserv-proxy/wrapper.nix b/pkgs/development/tools/haskell/iserv-proxy/wrapper.nix
deleted file mode 100644
index c179e61924d3..000000000000
--- a/pkgs/development/tools/haskell/iserv-proxy/wrapper.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  haskell,
-  buildHaskellPackages,
-  buildPackages,
-  iserv-proxy,
-  writeShellSriptBin,
-}:
-
-let
-  emulator = stdenv.hostPlatform.emulator buildPackages;
-
-  makeWrapperScript =
-    enableProfiling:
-    let
-      iserv-proxy = haskell.lib.compose.overrideCabal {
-        enableLibraryProfiling = enableProfiling;
-        enableExecutableProfiling = enableProfiling;
-      } iserv-proxy;
-    in
-    writeShellScriptBin ("iserv-wrapper" + lib.optionalString enableProfiling "-prof") ''
-      set -euo pipefail
-      PORT=$((5000 + $RANDOM % 5000))
-      (>&2 echo "---> Starting interpreter on port $PORT")
-      ${emulator} ${lib.getExe' iserv-proxy "iserv-proxy"} tmp $PORT &
-      RISERV_PID="$!"
-      trap "kill $RISERV_PID" EXIT # Needs cleanup when building without sandbox
-      ${lib.getExe' buildHaskellPackages.iserv-proxy "iserv-proxy"} $@ 127.0.0.1 "$PORT"
-      (>&2 echo "---> killing interpreter...")
-    '';
-in
-
-symlinkJoin {
-  name = "iserv-proxy-wrapper";
-  paths = map makeWrapperScript [
-    false
-    true
-  ];
-}
