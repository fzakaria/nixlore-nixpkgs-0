From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openapi-generator-cli: add passthru.updateScript
Date: Sun, 02 Nov 2025 01:33:02 +0000
Message-ID: <457682.patch.f2d23ab87290@nixpkgs.nixlore.dev>
In-Reply-To: <457682@nixpkgs.nixlore.dev>
References: <457682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457682/commits/f2d23ab872907ce9cae13158eaaf83b652f5a5f6
X-GitHub-Login: 4a-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index c6a5b4950696..d749b8364138 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   maven,
   makeWrapper,
+  nix-update-script,
 }:
 
 let
@@ -47,8 +48,11 @@ let
       runHook postInstall
     '';
 
-    passthru.tests.example = callPackage ./example.nix {
-      openapi-generator-cli = this;
+    passthru = {
+      updateScript = nix-update-script { };
+      tests.example = callPackage ./example.nix {
+        openapi-generator-cli = this;
+      };
     };
 
     meta = {
