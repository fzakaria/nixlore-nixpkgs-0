From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandhole: 0.10.3 -> 0.10.4
Date: Wed, 21 Oct 2026 16:24:56 +0000
Message-ID: <576911.patch.e95e0c77ba3d@nixpkgs.nixlore.dev>
In-Reply-To: <576911@nixpkgs.nixlore.dev>
References: <576911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576911/commits/e95e0c77ba3d3a7c1aaead676441cd556ad22b27
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandhole/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sa/sandhole/package.nix b/pkgs/by-name/sa/sandhole/package.nix
index 4bc6769d439c..d34b83275f7f 100644
--- a/pkgs/by-name/sa/sandhole/package.nix
+++ b/pkgs/by-name/sa/sandhole/package.nix
@@ -1,6 +1,6 @@
 {
   cmake,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   installShellFiles,
   lib,
   lld,
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sandhole";
-  version = "0.10.3";
+  version = "0.10.4";
 
-  src = fetchFromGitHub {
-    owner = "EpicEric";
+  src = fetchFromCodeberg {
+    owner = "sandhole";
     repo = "sandhole";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Bs8J+aHxKoHX8ksxe/iwl297rVyKDk4nm3+vzzh7Lo=";
+    hash = "sha256-B5Viu9xdUrwZKbV9lUO1gtj7jAMibIoPetCrQFlHqNg=";
   };
 
-  cargoHash = "sha256-DQWVTI7cwVuqWSXMkAw4RwRtp1SXeJj0idP3C68QTT4=";
+  cargoHash = "sha256-z+KxjwggxbYUpvh6L2ZY/dAXL0jiSt8LAvUk7G5fXbM=";
 
   nativeBuildInputs = [
     cmake
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       No extra software required to beat NAT!
     '';
     homepage = "https://sandhole.com.br";
-    changelog = "https://github.com/EpicEric/sandhole/releases/tag/v${finalAttrs.version}";
+    changelog = "https://codeberg.org/sandhole/sandhole/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Plus;
     mainProgram = "sandhole";
     maintainers = with lib.maintainers; [ EpicEric ];
