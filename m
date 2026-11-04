From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelorama: support arm on mac
Date: Wed, 04 Nov 2026 09:29:59 +0000
Message-ID: <583119.patch.faa96df8457c@nixpkgs.nixlore.dev>
In-Reply-To: <583119@nixpkgs.nixlore.dev>
References: <583119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583119/commits/faa96df8457c33133bbb0073d30d4e0f5ea631ed
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelorama/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
index 180a535dc8b4..f9a3563ac579 100644
--- a/pkgs/by-name/pi/pixelorama/package.nix
+++ b/pkgs/by-name/pi/pixelorama/package.nix
@@ -78,11 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free & open-source 2D sprite editor, made with the Godot Engine";
     changelog = "https://github.com/Orama-Interactive/Pixelorama/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
     maintainers = with lib.maintainers; [ felschr ];
     mainProgram = "pixelorama";
   };
