From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stump: enable auto update PRs via nix-update-script
Date: Tue, 23 Jun 2026 12:28:42 +0000
Message-ID: <534569.patch.4387325b40b4@nixpkgs.nixlore.dev>
In-Reply-To: <534569@nixpkgs.nixlore.dev>
References: <534569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534569/commits/4387325b40b42d72a67e467b7298a56a3b1e0a96
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stump/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index 614b50bbd4ac..e926c610f82e 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -16,6 +16,7 @@
   cacert,
   pkg-config,
   makeWrapper,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stump";
@@ -101,7 +102,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set-default API_VERSION v1
   '';
 
-  passthru.tests = nixosTests.stump;
+  passthru = {
+    tests = nixosTests.stump;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
 
   meta = {
     homepage = "https://stumpapp.dev/";
