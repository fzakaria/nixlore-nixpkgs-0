From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] amd-libflame: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:43 +0000
Message-ID: <516135.patch.d88e08c36891@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/d88e08c3689169c43649203cc2c32180a9f62851
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amd-libflame/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amd-libflame/package.nix b/pkgs/by-name/am/amd-libflame/package.nix
index b72755f874b2..26a2921de2c5 100644
--- a/pkgs/by-name/am/amd-libflame/package.nix
+++ b/pkgs/by-name/am/amd-libflame/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs build
 
     # Enforce reproducible build compiler flags
-    substituteInPlace CMakeLists.txt --replace '-mtune=native' ""
+    substituteInPlace CMakeLists.txt --replace-fail '-mtune=native' ""
   '';
 
   env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
