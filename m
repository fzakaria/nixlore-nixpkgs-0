From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: 2.11.0 -> 2.12.1
Date: Thu, 01 Oct 2026 19:48:45 +0000
Message-ID: <569151.patch.98e93874beac@nixpkgs.nixlore.dev>
In-Reply-To: <569151@nixpkgs.nixlore.dev>
References: <569151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569151/commits/98e93874beac3937ab87d93d64167af31b509b36
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix            | 8 ++++----
 pkgs/tools/system/netdata/use-local-sqlite.patch | 4 +---
 pkgs/top-level/all-packages.nix                  | 5 ++++-
 3 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 5bb9578574fb..0d179a9f0101 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -66,13 +66,13 @@ stdenv.mkDerivation (
   finalAttrs:
   {
     pname = "netdata";
-    version = "2.11.0";
+    version = "2.12.1";
 
     src = fetchFromGitHub {
       owner = "netdata";
       repo = "netdata";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-ANXncPtAo3qkhqmOWEQ4wY8oAT5tWvIRS7QVxoT/cMs=";
+      hash = "sha256-ZVLqxkM+73hwhB34SzXwnbobCW7Y+bdSCmeyFdRjpsg=";
       fetchSubmodules = true;
     };
 
@@ -322,7 +322,7 @@ stdenv.mkDerivation (
 
           sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
 
-          vendorHash = "sha256-hjq91syiZYhVT8udA2LTrBSr0IoYs1WolwAKhO+yTj4=";
+          vendorHash = "sha256-wE3sCKlqBw4GuNRtGaN0hc6LBG+gXXFHCP41fgjDhK0=";
           proxyVendor = true;
           doCheck = false;
 
@@ -375,7 +375,7 @@ stdenv.mkDerivation (
             src
             cargoRoot
             ;
-          hash = "sha256-u8x2vYIStJQvHokHmgL0fl6kCamM2dpl81re1BxSi0Y=";
+          hash = "sha256-eUsgb82KDB9T2UjAIUzp7+EGt8qZDI2kc5y/ykeT6ZA=";
         })
         (rustPlatform.fetchCargoVendor {
           pname = "${finalAttrs.pname}-nd-jf";
diff --git a/pkgs/tools/system/netdata/use-local-sqlite.patch b/pkgs/tools/system/netdata/use-local-sqlite.patch
index 8853bd23dda8..5813bcfc7428 100644
--- a/pkgs/tools/system/netdata/use-local-sqlite.patch
+++ b/pkgs/tools/system/netdata/use-local-sqlite.patch
@@ -11,16 +11,14 @@ index de3e0c0..b691e8a 100644
  function(netdata_bundle_sqlite3)
          message(STATUS "Preparing SQLite ${SQLITE_VERSION}")
  
-@@ -28,7 +30,13 @@ function(netdata_bundle_sqlite3)
+@@ -28,7 +30,11 @@ function(netdata_bundle_sqlite3)
  
          file(MAKE_DIRECTORY "${sqlite_OUTPUT_DIR}")
  
 -        if(SQLITE_USE_GIT)
 +        if(NETDATA_SQLITE_SOURCE_PATH)
-+                message(STATUS "Using local SQLite source archive: ${NETDATA_SQLITE_SOURCE_PATH}")
 +                set(SQLITE_FETCH_ARGS
 +                        URL "${NETDATA_SQLITE_SOURCE_PATH}"
-+                        URL_HASH "SHA256=${SQLITE_TARBALL_SHA256}"
 +                )
 +        elseif(SQLITE_USE_GIT)
                  message(STATUS "Fetching SQLite via git clone")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae4e402e14aa..a9d9343453f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2319,7 +2319,10 @@ with pkgs;
     )
   );
 
-  netdata = callPackage ../tools/system/netdata { };
+  netdata = callPackage ../tools/system/netdata {
+    go = go_1_27;
+    buildGoModule = buildGo127Module;
+  };
   netdataCloud = netdata.override {
     withCloudUi = true;
   };
