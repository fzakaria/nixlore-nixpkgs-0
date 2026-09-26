From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meslo-lgs-nf: unstable-2023-04-03 -> 2.3.3
Date: Sat, 26 Sep 2026 22:31:50 +0000
Message-ID: <567261.patch.11ee61bfc4fb@nixpkgs.nixlore.dev>
In-Reply-To: <567261@nixpkgs.nixlore.dev>
References: <567261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567261/commits/11ee61bfc4fbf0c0435efab08a8da22e53ccddf0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meslo-lgs-nf/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/meslo-lgs-nf/package.nix b/pkgs/by-name/me/meslo-lgs-nf/package.nix
index 7fa29d4f4146..717b3c4eac63 100644
--- a/pkgs/by-name/me/meslo-lgs-nf/package.nix
+++ b/pkgs/by-name/me/meslo-lgs-nf/package.nix
@@ -5,15 +5,18 @@
   installFonts,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "meslo-lgs-nf";
-  version = "unstable-2023-04-03";
+  version = "2.3.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "romkatv";
     repo = "powerlevel10k-media";
-    rev = "145eb9fbc2f42ee408dacd9b22d8e6e0e553f83d";
-    sha256 = "sha256-8xwVOlOP1SresbReNh1ce2Eu12KdIwdJSg6LKM+k2ng=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8xwVOlOP1SresbReNh1ce2Eu12KdIwdJSg6LKM+k2ng=";
   };
 
   nativeBuildInputs = [ installFonts ];
@@ -25,4 +28,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ bbigras ];
     platforms = lib.platforms.all;
   };
-}
+})
