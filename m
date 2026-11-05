From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubebuilder: add updateScript
Date: Thu, 05 Nov 2026 01:03:12 +0000
Message-ID: <583413.patch.b8627f1bcf6c@nixpkgs.nixlore.dev>
In-Reply-To: <583413@nixpkgs.nixlore.dev>
References: <583413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583413/commits/b8627f1bcf6ca723dca102d3660e199dd36f96bd
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/by-name/ku/kubebuilder/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index 70db72337fe5..ce8f858833f9 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -8,6 +8,7 @@
   gnumake,
   installShellFiles,
   testers,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -57,10 +58,13 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/kubebuilder completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    command = "${finalAttrs.finalPackage}/bin/kubebuilder version";
-    package = finalAttrs.finalPackage;
-    version = "v${finalAttrs.version}";
+  passthru = {
+    tests.version = testers.testVersion {
+      command = "${finalAttrs.finalPackage}/bin/kubebuilder version";
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
