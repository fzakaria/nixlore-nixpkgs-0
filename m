From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: set pname and version
Date: Thu, 15 Jan 2026 21:38:34 +0000
Message-ID: <480487.patch.b1bf78aa7711@nixpkgs.nixlore.dev>
In-Reply-To: <480487@nixpkgs.nixlore.dev>
References: <480487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480487/commits/b1bf78aa771118d91f1fce1a705d2972f7509dc4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unixtools.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 4aea1b23e347..20e246db3c7c 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -42,9 +42,9 @@ let
           priority = 10;
           platforms = platforms.${stdenv.hostPlatform.parsed.kernel.name} or platforms.all;
         };
+        inherit (provider) version pname;
         passthru = {
           inherit provider;
-          inherit (provider) version;
         }
         // lib.optionalAttrs (builtins.hasAttr "binlore" providers) {
           binlore.out = (binlore.synthesize (getBin bins.${cmd}) providers.binlore);
@@ -74,9 +74,7 @@ let
   more_compat =
     runCommand pkgs.less.name
       {
-        passthru = {
-          inherit (pkgs.less) version;
-        };
+        inherit (pkgs.less) version pname;
       }
       ''
         mkdir -p $out/bin
@@ -267,8 +265,7 @@ let
   makeCompat =
     pname: paths:
     buildEnv {
-      name = "${pname}-${version}";
-      inherit paths;
+      inherit paths pname version;
     };
 
   # Compatibility derivations
