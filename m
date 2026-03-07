From: "Philip Kranz" <pk@pmlk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qusb2snes: add enableGui option (true by default)
Date: Sat, 07 Mar 2026 16:13:46 +0000
Message-ID: <497613.patch.750c165f916c@nixpkgs.nixlore.dev>
In-Reply-To: <497613@nixpkgs.nixlore.dev>
References: <497613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497613/commits/750c165f916cf9e3844450289f25f895585edd01
X-GitHub-Login: talanis85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qusb2snes/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
index 0c8c31de5183..ae272cc1196b 100644
--- a/pkgs/by-name/qu/qusb2snes/package.nix
+++ b/pkgs/by-name/qu/qusb2snes/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   qt6,
   installShellFiles,
+  enableGui ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   qmakeFlags = [
     "QUsb2snes.pro"
     "CONFIG+=release"
-  ];
+  ]
+  ++ lib.optional (!enableGui) "QUSB2SNES_NOGUI=1";
 
   installPhase = ''
     runHook preInstall
