From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] budgie-systemmonitor-applet: Switch to libpeas-2
Date: Sun, 02 Nov 2025 20:05:58 +0000
Message-ID: <457894.patch.48d6568862de@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/48d6568862de47cd5be07d75d729b6ab914d497c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.
---
 .../by-name/bu/budgie-systemmonitor-applet/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix b/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
index b4bb9cb2ae23..14ca2c0c4188 100644
--- a/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
@@ -7,7 +7,7 @@
   gtk3,
   libgee,
   libgtop,
-  libpeas,
+  libpeas2,
   meson,
   ninja,
   nix-update-script,
@@ -45,9 +45,15 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libgee
     libgtop
-    libpeas
+    libpeas2
   ];
 
+  postPatch = ''
+    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
+    substituteInPlace meson.build \
+      --replace-fail "dependency('libpeas-1.0', version: '>= 1.8.0')" "dependency('libpeas-2')"
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
