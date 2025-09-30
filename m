From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unixtools: ensure all packages have pname and version
Date: Tue, 30 Sep 2025 16:42:38 +0000
Message-ID: <447530.patch.ae0fa9a5d486@nixpkgs.nixlore.dev>
In-Reply-To: <447530@nixpkgs.nixlore.dev>
References: <447530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447530/commits/ae0fa9a5d48680107d12899207d1d489fc74fa69
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/top-level/unixtools.nix | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index f0ed6b55dd36..6d252bd79fa9 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -34,9 +34,12 @@ let
       provider = providers.${stdenv.hostPlatform.parsed.kernel.name} or providers.linux;
       bin = "${getBin provider}/bin/${cmd}";
       manDir = "${getOutput "man" provider}/share/man";
+      pname = "${cmd}-${provider.pname}";
+      inherit (provider) version;
     in
-    runCommand "${cmd}-${provider.name}"
+    runCommand "${pname}-${version}"
       {
+        inherit pname version;
         meta = {
           mainProgram = cmd;
           priority = 10;
@@ -44,7 +47,6 @@ let
         };
         passthru = {
           inherit provider;
-          inherit (provider) version;
         }
         // lib.optionalAttrs (builtins.hasAttr "binlore" providers) {
           binlore.out = (binlore.synthesize (getBin bins.${cmd}) providers.binlore);
@@ -71,10 +73,19 @@ let
 
   # more is unavailable in darwin
   # so we just use less
-  more_compat = runCommand "more-${pkgs.less.name}" { } ''
-    mkdir -p $out/bin
-    ln -s ${pkgs.less}/bin/less $out/bin/more
-  '';
+  more_compat =
+    let
+      pname = "more-${pkgs.less.pname}";
+      version = pkgs.less.version;
+    in
+    runCommand "${pname}-${version}"
+      {
+        inherit pname version;
+      }
+      ''
+        mkdir -p $out/bin
+        ln -s ${pkgs.less}/bin/less $out/bin/more
+      '';
 
   bins = mapAttrs singleBinary {
     # singular binaries
@@ -260,8 +271,7 @@ let
   makeCompat =
     pname: paths:
     buildEnv {
-      name = "${pname}-${version}";
-      inherit paths;
+      inherit paths pname version;
     };
 
   # Compatibility derivations
