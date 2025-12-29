From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] helix-gpt: switch to bun.fetchDeps and bun.configHook
Date: Mon, 29 Dec 2025 05:08:17 +0000
Message-ID: <474966.patch.51916c61a569@nixpkgs.nixlore.dev>
In-Reply-To: <474966@nixpkgs.nixlore.dev>
References: <474966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474966/commits/51916c61a5698aca4e21b5813449034d05fa7939
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix-gpt/package.nix | 46 ++++++++-------------------
 1 file changed, 13 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/he/helix-gpt/package.nix b/pkgs/by-name/he/helix-gpt/package.nix
index f6c3f3eeb8da..fc67baf4b89c 100644
--- a/pkgs/by-name/he/helix-gpt/package.nix
+++ b/pkgs/by-name/he/helix-gpt/package.nix
@@ -5,44 +5,25 @@
   bun,
   makeBinaryWrapper,
 }:
-let
-  pin = lib.importJSON ./pin.json;
+stdenv.mkDerivation rec {
+  pname = "helix-gpt";
+  version = "0.34";
   src = fetchFromGitHub {
     owner = "leona";
     repo = "helix-gpt";
-    rev = pin.version;
-    hash = pin.srcHash;
+    rev = version;
+    hash = "sha256-F2E+B4kKLpX4g/iCv0i71hSx4xdV6fdkwksslELdZUQ=";
   };
-  node_modules = stdenv.mkDerivation {
-    pname = "helix-gpt-node_modules";
-    inherit src;
-    version = pin.version;
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-      "GIT_PROXY_COMMAND"
-      "SOCKS_SERVER"
-    ];
-    nativeBuildInputs = [ bun ];
-    dontConfigure = true;
-    buildPhase = ''
-      bun install --no-progress --frozen-lockfile
-    '';
-    installPhase = ''
-      mkdir -p $out/node_modules
-
-      cp -R ./node_modules $out
-    '';
-    outputHash = pin."${stdenv.system}";
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    bun.configHook
+  ];
+
+  bunDeps = bun.fetchDeps {
+    inherit src version pname;
+    hash = "sha256-h/fEGJNdh3HlFOIg6wVekBFJY+JSv+lMAKA1oB7HV54=";
   };
-in
-stdenv.mkDerivation {
-  pname = "helix-gpt";
-  version = pin.version;
-  inherit src;
-  nativeBuildInputs = [ makeBinaryWrapper ];
 
-  dontConfigure = true;
   dontBuild = true;
 
   installPhase = ''
@@ -50,7 +31,6 @@ stdenv.mkDerivation {
 
     mkdir -p $out/bin
 
-    ln -s ${node_modules}/node_modules $out
     cp -R ./* $out
 
     # bun is referenced naked in the package.json generated script
