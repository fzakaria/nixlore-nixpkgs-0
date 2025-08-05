From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomb: 2.12 -> 2.13
Date: Tue, 05 Aug 2025 07:02:18 +0000
Message-ID: <431098.patch.3be7b9f72a59@nixpkgs.nixlore.dev>
In-Reply-To: <431098@nixpkgs.nixlore.dev>
References: <431098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431098/commits/3be7b9f72a59dd6ab1e66420384fc458638ce53c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomb/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
index f240d3911818..171751e5f84f 100644
--- a/pkgs/by-name/to/tomb/package.nix
+++ b/pkgs/by-name/to/tomb/package.nix
@@ -43,13 +43,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tomb";
-  version = "2.12";
+  version = "2.13";
 
   src = fetchFromGitHub {
     owner = "dyne";
-    repo = "Tomb";
+    repo = "tomb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P8YS6PlfrAHY2EsSyCG8QAeDbN7ChHmjxtqIAtMLomk=";
+    hash = "sha256-z7LkCes0wg+1bZrNXXy4Lh5VwMotCULJQy5DmCisu+Q=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -63,6 +63,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # if not, it shows .tomb-wrapped when running
     substituteInPlace tomb \
       --replace-fail 'TOMBEXEC=$0' 'TOMBEXEC=tomb'
+
+    # Fix version variable
+    sed -i 's/VERSION=".*"/VERSION="${finalAttrs.version}"/' tomb
   '';
 
   installPhase = ''
@@ -84,7 +87,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "File encryption on GNU/Linux";
     homepage = "https://dyne.org/tomb/";
-    changelog = "https://github.com/dyne/Tomb/blob/v${finalAttrs.version}/ChangeLog.md";
+    changelog = "https://github.com/dyne/tomb/blob/v${finalAttrs.version}/ChangeLog.md";
     license = lib.licenses.gpl3Only;
     mainProgram = "tomb";
     maintainers = with lib.maintainers; [
