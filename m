From: "unixpariah" <100892812+unixpariah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pince: use finalAttrs pattern instead of rec
Date: Sat, 04 Oct 2025 15:40:13 +0000
Message-ID: <448563.patch.84083e86c204@nixpkgs.nixlore.dev>
In-Reply-To: <448563@nixpkgs.nixlore.dev>
References: <448563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448563/commits/84083e86c2049e3619af8647ee42b12d65a3d0c7
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pince/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
index 3f10c697d500..f25b49b8bde7 100644
--- a/pkgs/by-name/pi/pince/package.nix
+++ b/pkgs/by-name/pi/pince/package.nix
@@ -54,14 +54,14 @@ let
     '';
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pince";
   version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "korcankaraokcu";
     repo = "PINCE";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-hGPENzcMbXTRZ57wxTDIGPK9dDvjKVeGwhgGX6fB25I=";
     fetchSubmodules = true;
   };
@@ -145,4 +145,4 @@ stdenv.mkDerivation rec {
     mainProgram = "PINCE";
     platforms = lib.platforms.linux;
   };
-}
+})
