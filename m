From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Thu, 09 Apr 2026 19:32:12 +0000
Message-ID: <508408.patch.b6b3bd01a59c@nixpkgs.nixlore.dev>
In-Reply-To: <508408@nixpkgs.nixlore.dev>
References: <508408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508408/commits/b6b3bd01a59c9cb68d5397797a4096cfad9cafb1
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: GraysonTinker <146041509+GraysonTinker@users.noreply.github.com>
---
 pkgs/by-name/ru/rustlock/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rustlock/package.nix b/pkgs/by-name/ru/rustlock/package.nix
index b06ef380dfb5..c898f31618c1 100644
--- a/pkgs/by-name/ru/rustlock/package.nix
+++ b/pkgs/by-name/ru/rustlock/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "JorySeverijnse";
     repo = "rustlock";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mfQcMCUDncEZ/4qzMna//uzhtrow4axnuTnF88wnvi0=";
   };
 
@@ -40,12 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
   ];
 
-  meta = with lib; {
+  meta = {
     description = "A high-performance Wayland screen locker written in Rust";
     homepage = "https://github.com/JorySeverijnse/rustlock";
     license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ JorySeverijnse ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ JorySeverijnse ];
     mainProgram = "rustlock";
   };
 })
