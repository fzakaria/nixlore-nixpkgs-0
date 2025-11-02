From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] budgie-user-indicator-redux: Switch to libpeas-2
Date: Sun, 02 Nov 2025 20:05:59 +0000
Message-ID: <457894.patch.9eb007eb571d@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/9eb007eb571d0152189faab2e98c1aacbab77743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.
---
 .../by-name/bu/budgie-user-indicator-redux/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
index 8a90ba6725ed..4c398702469d 100644
--- a/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
+++ b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
@@ -7,7 +7,7 @@
   gtk3,
   intltool,
   libgee,
-  libpeas,
+  libpeas2,
   meson,
   ninja,
   nix-update-script,
@@ -40,10 +40,16 @@ stdenv.mkDerivation (finalAttrs: {
     budgie-desktop
     gtk3
     libgee
-    libpeas
+    libpeas2
     sassc
   ];
 
+  postPatch = ''
+    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
+    substituteInPlace meson.build \
+      --replace-fail "dependency('libpeas-1.0', version: '>= 1.26.0')" "dependency('libpeas-2')"
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
