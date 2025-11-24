From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] akku: 1.1.0-unstable-2024-03-03 -> 1.1.0-unstable-2025-11-08
Date: Mon, 24 Nov 2025 10:49:33 +0000
Message-ID: <464532.patch.c9eed41af43a@nixpkgs.nixlore.dev>
In-Reply-To: <464532@nixpkgs.nixlore.dev>
References: <464532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464532/commits/c9eed41af43ad7fe74490625fcfcf7b5c592f112
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/akku.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
index d487a20d85b3..e539e1315b0a 100644
--- a/pkgs/tools/package-management/akku/akku.nix
+++ b/pkgs/tools/package-management/akku/akku.nix
@@ -7,16 +7,17 @@
   git,
   guile,
   curl,
+  nix-update-script,
 }:
 stdenv.mkDerivation rec {
   pname = "akku";
-  version = "1.1.0-unstable-2024-03-03";
+  version = "1.1.0-unstable-2025-11-08";
 
   src = fetchFromGitLab {
     owner = "akkuscm";
     repo = "akku";
-    rev = "cb996572fe0dbe74a42d2abeafadffaea2bf8ae3";
-    sha256 = "sha256-6xqASnFxzz0yE5oJnh15SOB74PVrVkMVwS3PwKAmgks=";
+    rev = "411b79ffb40f5ee3b50a72c5a2d5aea97f023c93";
+    sha256 = "sha256-5e4W33EnKvUoLvTsmTPp3GFZsMZp0p3wDwpD9t3clCk=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +39,10 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = with lib; {
     homepage = "https://akkuscm.org/";
     description = "Language package manager for Scheme";
