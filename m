From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hydrogen-web{,-unwrapped}: migrate to finalAttrs, move config parameter out of top-level
Date: Thu, 25 Jun 2026 21:45:18 +0000
Message-ID: <535401.patch.4052e6b3db96@nixpkgs.nixlore.dev>
In-Reply-To: <535401@nixpkgs.nixlore.dev>
References: <535401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535401/commits/4052e6b3db96aef7ca375a2ba3cfe0e78b76631a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../instant-messengers/hydrogen-web/unwrapped.nix    |  5 ++++-
 .../instant-messengers/hydrogen-web/wrapper.nix      | 12 ++++++++----
 pkgs/top-level/all-packages.nix                      | 11 ++++-------
 3 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix b/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
index adbe9fa9659c..56ba1f6bfe34 100644
--- a/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
@@ -13,10 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hydrogen-web";
   version = "0.5.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "hydrogen-web";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-pXrmWPp4/MYIS1FHEGzAxGbh4OnTaiPudg+NauvA6Vc=";
   };
 
diff --git a/pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix b/pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix
index af89a8d9f82a..b6ff78f800d4 100644
--- a/pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/hydrogen-web/wrapper.nix
@@ -2,16 +2,20 @@
   stdenv,
   jq,
   hydrogen-web-unwrapped,
-  conf ? { },
+  config,
+  conf ? config.hydrogen-web.conf or { },
 }:
 
-if (conf == { }) then
+if conf == { } then
   hydrogen-web-unwrapped
 else
-  stdenv.mkDerivation {
+  stdenv.mkDerivation (finalAttrs: {
     pname = "${hydrogen-web-unwrapped.pname}-wrapped";
     inherit (hydrogen-web-unwrapped) version meta;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     dontUnpack = true;
 
     nativeBuildInputs = [ jq ];
@@ -26,4 +30,4 @@ else
 
       runHook postInstall
     '';
-  }
+  })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bb26534613f..61e20e1d256c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8897,13 +8897,10 @@ with pkgs;
 
   hachoir = with python3Packages; toPythonApplication hachoir;
 
-  hydrogen-web-unwrapped =
-    callPackage ../applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
-      { };
-
-  hydrogen-web = callPackage ../applications/networking/instant-messengers/hydrogen-web/wrapper.nix {
-    conf = config.hydrogen-web.conf or { };
-  };
+  inherit (callPackage ../applications/networking/instant-messengers/hydrogen-web { })
+    hydrogen-web
+    hydrogen-web-unwrapped
+    ;
 
   hledger = haskell.lib.compose.justStaticExecutables haskellPackages.hledger;
   hledger-iadd = haskell.lib.compose.justStaticExecutables haskellPackages.hledger-iadd;
