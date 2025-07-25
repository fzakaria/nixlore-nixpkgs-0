From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcryptui: unpin autotools
Date: Fri, 25 Jul 2025 12:46:37 +0000
Message-ID: <428309.patch.e253b91195db@nixpkgs.nixlore.dev>
In-Reply-To: <428309@nixpkgs.nixlore.dev>
References: <428309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428309/commits/e253b91195db10582936686d594cbf00238ec502
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcryptui/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                   | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcryptui/default.nix b/pkgs/development/libraries/libcryptui/default.nix
index 26cb2f33b42d..29242b97154e 100644
--- a/pkgs/development/libraries/libcryptui/default.nix
+++ b/pkgs/development/libraries/libcryptui/default.nix
@@ -9,6 +9,7 @@
   glib,
   gnome,
   gtk3,
+  gtk-doc,
   gnupg,
   gpgme,
   dbus-glib,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     pkg-config
     dbus-glib # dbus-binding-tool
     gtk3 # AM_GLIB_GNU_GETTEXT
+    gtk-doc
     intltool
     autoreconfHook
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a31a981e57e2..8a15f02cd351 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3426,7 +3426,6 @@ with pkgs;
   };
 
   libcryptui = callPackage ../development/libraries/libcryptui {
-    autoreconfHook = buildPackages.autoreconfHook269;
     gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
   };
 
