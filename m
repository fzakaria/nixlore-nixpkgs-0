From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] budgie-analogue-clock-applet: Switch to libpeas-2
Date: Sun, 02 Nov 2025 20:05:57 +0000
Message-ID: <457894.patch.4e8ecda21725@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/4e8ecda21725bc1538f2f2273cb077e11b18ddef
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.
---
 .../bu/budgie-analogue-clock-applet/package.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
index bd0b1dcf1d0e..f2c93edc49b6 100644
--- a/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
@@ -8,7 +8,7 @@
   vala,
   budgie-desktop,
   gtk3,
-  libpeas,
+  libpeas2,
   nix-update-script,
 }:
 
@@ -33,9 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     budgie-desktop
     gtk3
-    libpeas
+    libpeas2
   ];
 
+  postPatch = ''
+    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
+    substituteInPlace meson.build \
+      --replace-fail "dependency('libpeas-1.0')" "dependency('libpeas-2')"
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
