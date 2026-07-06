From: =?utf-8?q?Moritz_B=C3=B6hme?= <git-207b3e3a@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimhjkl: 0.5.1 -> 0.6.0
Date: Mon, 06 Jul 2026 10:35:35 +0000
Message-ID: <538937.patch.476b9e8324af@nixpkgs.nixlore.dev>
In-Reply-To: <538937@nixpkgs.nixlore.dev>
References: <538937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538937/commits/476b9e8324afcda213d2bcb7f6bfc9306ba11df9
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimhjkl/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vimhjkl/package.nix b/pkgs/by-name/vi/vimhjkl/package.nix
index 8ae06e3c9d42..936c44520a87 100644
--- a/pkgs/by-name/vi/vimhjkl/package.nix
+++ b/pkgs/by-name/vi/vimhjkl/package.nix
@@ -3,11 +3,12 @@
   python3Packages,
   fetchFromGitHub,
   nix-update-script,
+  testers,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "vimhjkl";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "S-Sigdel";
     repo = "vimhjkl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Hh6bXuuK3udixgU32yFWkBa9NA3Z7kqI50ynSGCZ+o=";
+    hash = "sha256-uBXz2O2PwtnmibaR4e/l+lKIUh7WN2Hvh6nUfpUuEeA=";
   };
 
   build-system = [
@@ -31,7 +32,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "uv_build>=0.11,<0.12" "uv_build"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     description = "Learn vim from your terminal with spaced repetition";
