From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-staging: use `release-supported-systems.json`
Date: Thu, 19 Feb 2026 13:51:48 +0000
Message-ID: <492103.patch.1e7a16f3e50a@nixpkgs.nixlore.dev>
In-Reply-To: <492103@nixpkgs.nixlore.dev>
References: <492103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492103/commits/1e7a16f3e50ae95c4267bf4a33ce43f500296a4d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For consistency with `release.nix`.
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
