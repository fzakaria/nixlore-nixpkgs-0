From: "adam" <me@adamperkowski.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitget: update source repository
Date: Mon, 15 Dec 2025 19:20:51 +0000
Message-ID: <471109.patch.f2c593cd0ad0@nixpkgs.nixlore.dev>
In-Reply-To: <471109@nixpkgs.nixlore.dev>
References: <471109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471109/commits/f2c593cd0ad03e54d17b7cb920a0081e6a213343
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitget/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
index cfa57151f633..76f665e7de68 100644
--- a/pkgs/by-name/ki/kitget/package.nix
+++ b/pkgs/by-name/ki/kitget/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromGitea,
   rustPlatform,
   openssl,
   pkg-config,
@@ -10,7 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kitget";
   version = "0.0.2";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "adamperkowski";
     repo = "kitget";
     tag = "v${finalAttrs.version}";
@@ -27,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Display and customize cat images in your terminal";
-    homepage = "https://github.com/adamperkowski/kitget";
+    homepage = "https://codeberg.org/adamperkowski/kitget";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ adamperkowski ];
     mainProgram = "kitget";
