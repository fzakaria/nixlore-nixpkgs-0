From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] release-staging: use `release-supported-systems.json`
Date: Thu, 05 Mar 2026 23:38:24 +0000
Message-ID: <497020.patch.e4670639449a@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/e4670639449aec5f310e3d4f645492526595969f
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For consistency with `release.nix`.

(cherry picked from commit 1e7a16f3e50ae95c4267bf4a33ce43f500296a4d)
---
 pkgs/top-level/release-staging.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/top-level/release-staging.nix b/pkgs/top-level/release-staging.nix
index 3782c2c3d0c1..a789bb29e015 100644
--- a/pkgs/top-level/release-staging.nix
+++ b/pkgs/top-level/release-staging.nix
@@ -12,12 +12,7 @@
     revision = "0000000000000000000000000000000000000000";
   },
   # The platform doubles for which we build Nixpkgs.
-  supportedSystems ? [
-    "x86_64-linux"
-    "x86_64-darwin"
-    "aarch64-linux"
-    "aarch64-darwin"
-  ],
+  supportedSystems ? builtins.fromJSON (builtins.readFile ./release-supported-systems.json),
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
   nixpkgsArgs ? {
     config = {
