From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: 2.12.2 -> 2.12.3
Date: Mon, 09 Nov 2026 13:58:57 +0000
Message-ID: <585482.patch.706bd2185d97@nixpkgs.nixlore.dev>
In-Reply-To: <585482@nixpkgs.nixlore.dev>
References: <585482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585482/commits/706bd2185d97156df72ba9eea4db1778ca1f7420
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 88b170fab949..d616e84ae1c2 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -66,13 +66,13 @@ stdenv.mkDerivation (
   finalAttrs:
   {
     pname = "netdata";
-    version = "2.12.2";
+    version = "2.12.3";
 
     src = fetchFromGitHub {
       owner = "netdata";
       repo = "netdata";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-+HsS8x4og3FpQEyn+YBZRYjVNYNTn0PkhOStrsbhWP8=";
+      hash = "sha256-odSzIXCRJr1lePMSOyLfZ8qJZ/EI1j2RxZFbpM+9WR8=";
       fetchSubmodules = true;
     };
 
@@ -144,11 +144,11 @@ stdenv.mkDerivation (
     ++ lib.optional withCloudUi (
       replaceVars ./dashboard-v3-add.patch {
         # FIXME web.archive.org link can be replace once https://github.com/netdata/netdata-cloud/issues/1081 resolved
-        # last update 10/25/2026 01:43:42
+        # last update 11/09/2026 00:37:01
         dashboardPath = fetchzip {
           # The `if_` suffix is intentional, with out it the hash will vary depending on the region
-          url = "https://web.archive.org/web/20261025014342if_/https://app.netdata.cloud/agent.tar.gz";
-          hash = "sha256-SKPGpQLRo1CkwKyh5O1/jB7EsGzVqh7qxy4uuLrehJI=";
+          url = "https://web.archive.org/web/20261109003701if_/https://app.netdata.cloud/agent.tar.gz";
+          hash = "sha256-hA2ynyctynIJXyZFlcTtbm2sIVnMc87x+UMomMX0MvE=";
         };
       }
     );
@@ -322,7 +322,7 @@ stdenv.mkDerivation (
 
           sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
 
-          vendorHash = "sha256-wE3sCKlqBw4GuNRtGaN0hc6LBG+gXXFHCP41fgjDhK0=";
+          vendorHash = "sha256-TnPESR5++21k6cUsBTmDkUj069/phwoLDvPI7fbgJR4=";
           proxyVendor = true;
           doCheck = false;
 
