From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: 2.12.1 -> 2.12.2
Date: Sun, 25 Oct 2026 19:21:00 +0000
Message-ID: <578946.patch.99744f3cc241@nixpkgs.nixlore.dev>
In-Reply-To: <578946@nixpkgs.nixlore.dev>
References: <578946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578946/commits/99744f3cc241d84aba17c3f214c76dc0e01d5318
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 0d179a9f0101..88b170fab949 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -66,13 +66,13 @@ stdenv.mkDerivation (
   finalAttrs:
   {
     pname = "netdata";
-    version = "2.12.1";
+    version = "2.12.2";
 
     src = fetchFromGitHub {
       owner = "netdata";
       repo = "netdata";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-ZVLqxkM+73hwhB34SzXwnbobCW7Y+bdSCmeyFdRjpsg=";
+      hash = "sha256-+HsS8x4og3FpQEyn+YBZRYjVNYNTn0PkhOStrsbhWP8=";
       fetchSubmodules = true;
     };
 
@@ -144,11 +144,11 @@ stdenv.mkDerivation (
     ++ lib.optional withCloudUi (
       replaceVars ./dashboard-v3-add.patch {
         # FIXME web.archive.org link can be replace once https://github.com/netdata/netdata-cloud/issues/1081 resolved
-        # last update 12/10/2025 21:25:17
+        # last update 10/25/2026 01:43:42
         dashboardPath = fetchzip {
           # The `if_` suffix is intentional, with out it the hash will vary depending on the region
-          url = "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz";
-          hash = "sha256-8ovYkvt324l6f0YT6wTG+Y2u7VaVqotAdssnNTtHIEk=";
+          url = "https://web.archive.org/web/20261025014342if_/https://app.netdata.cloud/agent.tar.gz";
+          hash = "sha256-SKPGpQLRo1CkwKyh5O1/jB7EsGzVqh7qxy4uuLrehJI=";
         };
       }
     );
