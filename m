From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfarer: 1.2.4-unstable-2025-04-12 -> 1.4.0
Date: Fri, 22 May 2026 00:15:17 +0000
Message-ID: <522845.patch.474a47a0b320@nixpkgs.nixlore.dev>
In-Reply-To: <522845@nixpkgs.nixlore.dev>
References: <522845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522845/commits/474a47a0b3200a314deca4c99fbf81959306d690
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayfarer/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wa/wayfarer/package.nix b/pkgs/by-name/wa/wayfarer/package.nix
index 7cd100a454e8..efc152887688 100644
--- a/pkgs/by-name/wa/wayfarer/package.nix
+++ b/pkgs/by-name/wa/wayfarer/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   blueprint-compiler,
   desktop-file-utils,
   gst_all_1,
@@ -17,14 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayfarer";
-  version = "1.2.4-unstable-2025-04-12";
+  version = "1.4.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "stronnag";
     repo = "wayfarer";
-    # branch development - has new gtk4 code
-    rev = "2517004bb3c48653100f0c6a6da16fde7927755e";
-    hash = "sha256-ULmkjyBuqVwsFbLOdvqxvsAH1EF7zXFEBhU//nsV5sU=";
+    tag = finalAttrs.version;
+    hash = "sha256-+DKPRZjJ2Gg2TdoTk8LFsQlI3ecitLOGouVFEexwjkQ=";
   };
 
   postPatch = ''
@@ -57,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Screen recorder for GNOME / Wayland / pipewire";
-    homepage = "https://github.com/stronnag/wayfarer";
+    homepage = "https://codeberg.org/stronnag/wayfarer";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     mainProgram = "wayfarer";
