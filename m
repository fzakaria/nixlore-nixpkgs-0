From: "Jakob Wenzel" <git@jakobwenzel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitea-actions-runner: add update script
Date: Tue, 21 Jul 2026 13:20:25 +0000
Message-ID: <544221.patch.65cbf79c56c2@nixpkgs.nixlore.dev>
In-Reply-To: <544221@nixpkgs.nixlore.dev>
References: <544221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544221/commits/65cbf79c56c240ac5865cceb26827d2f18525794
X-GitHub-Login: jakobwenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 4040504bdd65..a66636f89053 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   testers,
   gitea-actions-runner,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -33,9 +34,12 @@ buildGoModule (finalAttrs: {
     mv "$out/bin/runner" "$out/bin/gitea-runner"
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = gitea-actions-runner;
-    version = "v${finalAttrs.version}";
+  passthru = {
+    tests.version = testers.testVersion {
+      package = gitea-actions-runner;
+      version = "v${finalAttrs.version}";
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
