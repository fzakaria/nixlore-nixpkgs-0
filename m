From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] interception-tools: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:22 +0000
Message-ID: <576368.patch.c23399dfe006@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/c23399dfe0061a6730c84e2f6d8398a999c3a3e8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/tools/inputmethods/interception-tools/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
index 36e311025bd0..f66433408840 100644
--- a/pkgs/tools/inputmethods/interception-tools/default.nix
+++ b/pkgs/tools/inputmethods/interception-tools/default.nix
@@ -11,13 +11,13 @@
   boost,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "interception-tools";
   version = "0.6.8";
   src = fetchFromGitLab {
     owner = "interception/linux";
     repo = "tools";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-jhdgfCWbkF+jD/iXsJ+fYKOtPymxcC46Q4w0aqpvcek=";
   };
 
@@ -46,9 +46,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Minimal composable infrastructure on top of libudev and libevdev";
     homepage = "https://gitlab.com/interception/linux/tools";
-    changelog = "https://gitlab.com/interception/linux/tools/-/tags/v${version}";
+    changelog = "https://gitlab.com/interception/linux/tools/-/tags/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-}
+})
