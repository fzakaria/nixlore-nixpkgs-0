From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disktree: 0.10.1 -> 0.11.0
Date: Fri, 13 Nov 2026 10:53:41 +0000
Message-ID: <587606.patch.307042a9b776@nixpkgs.nixlore.dev>
In-Reply-To: <587606@nixpkgs.nixlore.dev>
References: <587606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587606/commits/307042a9b776ee6d1efe4309db31613e03120247
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update disktree to 0.11.0 upstream release.

Assisted-by: Gemini CLI (gemini-3.8-flash)
---
 pkgs/by-name/di/disktree/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/disktree/package.nix b/pkgs/by-name/di/disktree/package.nix
index 463cde3d702f..67c0fe61c222 100644
--- a/pkgs/by-name/di/disktree/package.nix
+++ b/pkgs/by-name/di/disktree/package.nix
@@ -18,17 +18,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "disktree";
-  version = "0.10.1";
+  version = "0.11.0";
+
+  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tobi";
     repo = "disktree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HoJjSLQeLEK20SpEd40DakAwV6WTdtcWM779YCjI3Jk=";
+    hash = "sha256-b7VP3VgOS+zUTR2bhOh6JNcN5mIIeHL/fe3u/eHC+X4=";
   };
 
-  cargoHash = "sha256-+IG75eHRo1+4Sg5dq+b77UWYLKQlqPH30WtAnND/Cbk=";
+  cargoHash = "sha256-k+iLvOS+6o5oC+JcG9BJ3UUAzZAQpcpNelKCXsDx0Fw=";
 
   nativeBuildInputs = [
     pkg-config
@@ -78,7 +80,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/tobi/disktree";
     changelog = "https://github.com/tobi/disktree/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ domenkozar ];
+    maintainers = with lib.maintainers; [
+      domenkozar
+      kleinbem
+    ];
     mainProgram = "disktree";
     platforms = lib.platforms.linux;
   };
