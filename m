From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubebuilder: extend usage of finalAttrs
Date: Wed, 04 Mar 2026 18:08:36 +0000
Message-ID: <496625.patch.4fed632116a0@nixpkgs.nixlore.dev>
In-Reply-To: <496625@nixpkgs.nixlore.dev>
References: <496625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496625/commits/4fed632116a0e078eb77b77922e27da3fbd16832
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubebuilder/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index a8444fd34815..bf5cfc30e6e4 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -8,7 +8,6 @@
   gnumake,
   installShellFiles,
   testers,
-  kubebuilder,
 }:
 
 buildGoModule (finalAttrs: {
@@ -59,8 +58,8 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru.tests.version = testers.testVersion {
-    command = "${kubebuilder}/bin/kubebuilder version";
-    package = kubebuilder;
+    command = "${finalAttrs.finalPackage}/bin/kubebuilder version";
+    package = finalAttrs.finalPackage;
     version = "v${finalAttrs.version}";
   };
 
