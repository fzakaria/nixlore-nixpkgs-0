From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] muvm: 0.4.1 -> 0.5.0
Date: Sun, 21 Dec 2025 01:56:03 +0000
Message-ID: <472855.patch.b942e78a577a@nixpkgs.nixlore.dev>
In-Reply-To: <472855@nixpkgs.nixlore.dev>
References: <472855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472855/commits/b942e78a577a478f76c818a1c5848a56c6f0b546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muvm/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
index fafd024a3b0e..d4e277033e87 100644
--- a/pkgs/by-name/mu/muvm/package.nix
+++ b/pkgs/by-name/mu/muvm/package.nix
@@ -9,11 +9,11 @@
   systemd,
   udev,
   pkg-config,
-  procps,
   fex,
   writeShellApplication,
   coreutils,
   makeBinaryWrapper,
+  nix-update-script,
 # TODO: Enable again when sommelier is not broken.
 # For now, don't give false impression of sommelier being supported.
 # sommelier,
@@ -50,25 +50,22 @@ let
     "--execute-pre=${lib.getExe initScript}"
   ];
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "muvm";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "muvm";
-    rev = "muvm-${version}";
-    hash = "sha256-1XPhVEj7iqTxdWyYwNk6cbb9VRGuhpvvowYDPJb1cWU=";
+    tag = "muvm-${finalAttrs.version}";
+    hash = "sha256-k3Jj/Tzu5ZfnADMiVG7pAPqosrkZvhmehi0NMbyudN0=";
   };
 
-  cargoHash = "sha256-fkvdS0c1Ib8Kto44ou06leXy731cpMHXevyFR5RROt4=";
+  cargoHash = "sha256-jFNyQD2Hf1K5+wHDRD2WG70IJfZbL+hT/gtjeUnt5Mk=";
 
   postPatch = ''
     substituteInPlace crates/muvm/src/guest/bin/muvm-guest.rs \
       --replace-fail "/usr/lib/systemd/systemd-udevd" "${systemd}/lib/systemd/systemd-udevd"
-
-    substituteInPlace crates/muvm/src/monitor.rs \
-      --replace-fail "/sbin/sysctl" "${lib.getExe' procps "sysctl"}"
   ''
   # Only patch FEX path if we're aarch64, otherwise we don't want the derivation to pull in FEX in any way
   + lib.optionalString stdenv.hostPlatform.isAarch64 ''
@@ -95,6 +92,10 @@ rustPlatform.buildRustPackage rec {
     wrapProgram $out/bin/muvm ${wrapArgs}
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Run programs from your system in a microVM";
     homepage = "https://github.com/AsahiLinux/muvm";
@@ -106,4 +107,4 @@ rustPlatform.buildRustPackage rec {
     inherit (libkrun.meta) platforms;
     mainProgram = "muvm";
   };
-}
+})
