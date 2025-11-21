From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brltty: replace `systemd` with `systemdMinimal`
Date: Fri, 21 Nov 2025 14:34:53 +0000
Message-ID: <463760.patch.b3c06b90ece3@nixpkgs.nixlore.dev>
In-Reply-To: <463760@nixpkgs.nixlore.dev>
References: <463760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463760/commits/b3c06b90ece3d443ffca6d68075839397c4ea89b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brltty/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index a2bba6ec5aa2..e6fb8a20baef 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -13,8 +13,8 @@
   util-linux,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  systemdMinimal,
   ncurses,
   udevCheckHook,
   buildPackages,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     tcl # For TCL bindings
   ]
   ++ lib.optional alsaSupport alsa-lib
-  ++ lib.optional systemdSupport systemd;
+  ++ lib.optional systemdSupport systemdMinimal;
 
   doInstallCheck = true;
 
@@ -139,6 +139,6 @@ stdenv.mkDerivation rec {
      )
      substituteInPlace $out/libexec/brltty/systemd-wrapper \
        --replace 'logger' "${util-linux}/bin/logger" \
-       --replace 'udevadm' "${systemd}/bin/udevadm"
+       --replace 'udevadm' "${systemdMinimal}/bin/udevadm"
   '';
 }
