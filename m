From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brightnessctl: gate systemd support on availableOn for static builds
Date: Mon, 30 Nov 2026 14:42:01 +0000
Message-ID: <595594.patch.bb68b5f65ce9@nixpkgs.nixlore.dev>
In-Reply-To: <595594@nixpkgs.nixlore.dev>
References: <595594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595594/commits/bb68b5f65ce9520784b85a93574de7c6f26940a7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brightnessctl/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brightnessctl/package.nix b/pkgs/by-name/br/brightnessctl/package.nix
index 7d5adc5d32d9..bf2157e94ff9 100644
--- a/pkgs/by-name/br/brightnessctl/package.nix
+++ b/pkgs/by-name/br/brightnessctl/package.nix
@@ -6,6 +6,7 @@
   systemdLibs,
   coreutils,
   udevCheckHook,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "PREFIX="
     "DESTDIR=$(out)"
-    "ENABLE_SYSTEMD=1"
-  ];
+  ]
+  ++ lib.optional systemdSupport "ENABLE_SYSTEMD=1";
 
   installTargets = [
     "install"
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     udevCheckHook
   ];
-  buildInputs = [ systemdLibs ];
+  buildInputs = lib.optional systemdSupport systemdLibs;
 
   doInstallCheck = true;
 
