From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] typioca: modernize
Date: Wed, 05 Nov 2025 21:34:20 +0000
Message-ID: <458949.patch.837e69aaf286@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/837e69aaf2866db282f6a08e6f889ef3a6f426e6
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typioca/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ty/typioca/package.nix b/pkgs/by-name/ty/typioca/package.nix
index d24a3db91b32..538929d68616 100644
--- a/pkgs/by-name/ty/typioca/package.nix
+++ b/pkgs/by-name/ty/typioca/package.nix
@@ -6,14 +6,14 @@
   typioca,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "typioca";
   version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "bloznelis";
     repo = "typioca";
-    rev = version;
+    tag = "${finalAttrs.version}";
     hash = "sha256-fViYwewzhJUJjMupCYk1UsnnPAhByYZqYkuKD6MJNnE=";
   };
 
@@ -22,7 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/bloznelis/typioca/cmd.Version=${version}"
+    "-X=github.com/bloznelis/typioca/cmd.Version=${finalAttrs.version}"
   ];
 
   passthru.tests = {
@@ -31,12 +31,12 @@ buildGoModule rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Cozy typing speed tester in terminal";
     homepage = "https://github.com/bloznelis/typioca";
-    changelog = "https://github.com/bloznelis/typioca/releases/tag/${src.rev}";
-    license = licenses.mit;
+    changelog = "https://github.com/bloznelis/typioca/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "typioca";
   };
-}
+})
