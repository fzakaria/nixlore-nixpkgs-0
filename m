From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhx: rename from libHX
Date: Sun, 08 Feb 2026 21:05:40 +0000
Message-ID: <488481.patch.0fb2315b113b@nixpkgs.nixlore.dev>
In-Reply-To: <488481@nixpkgs.nixlore.dev>
References: <488481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488481/commits/0fb2315b113bbfd20e714560a5660181ad695466
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/hx/hxtools/package.nix   |  4 +--
 pkgs/by-name/li/libHX/package.nix     | 40 ---------------------------
 pkgs/by-name/li/libhx/package.nix     | 40 +++++++++++++++++++++++++++
 pkgs/by-name/pa/pam_mount/package.nix |  4 +--
 pkgs/top-level/aliases.nix            |  1 +
 5 files changed, 45 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/li/libHX/package.nix
 create mode 100644 pkgs/by-name/li/libhx/package.nix

diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
index deef21e399f1..a8ff6ac6d242 100644
--- a/pkgs/by-name/hx/hxtools/package.nix
+++ b/pkgs/by-name/hx/hxtools/package.nix
@@ -7,7 +7,7 @@
   bash,
   perl,
   perlPackages,
-  libHX,
+  libhx,
   nix-update-script,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Perl and Bash are pulled to make patchShebangs work.
     perl
     bash
-    libHX
+    libhx
   ]
   ++ (with perlPackages; [ TextCSV_XS ]);
 
diff --git a/pkgs/by-name/li/libHX/package.nix b/pkgs/by-name/li/libHX/package.nix
deleted file mode 100644
index f4da20d36771..000000000000
--- a/pkgs/by-name/li/libHX/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromCodeberg,
-  autoreconfHook,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libHX";
-  version = "5.3";
-
-  src = fetchFromCodeberg {
-    tag = "v${finalAttrs.version}";
-    owner = "jengelh";
-    repo = "libhx";
-    hash = "sha256-q9cIZhQx1BjD7Py0VEevKwFflJ1cdFn9RcW6q52t/h8=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://inai.de/projects/libhx/";
-    longDescription = ''
-      libHX is a C library (with some C++ bindings available) that provides data structures
-      and functions commonly needed, such as maps, deques, linked lists, string formatting
-      and autoresizing, option and config file parsing, type checking casts and more.
-    '';
-    changelog = "https://codeberg.org/jengelh/libhx/src/branch/master/doc/changelog.rst";
-    maintainers = with lib.maintainers; [ chillcicada ];
-    platforms = lib.platforms.linux;
-    license = with lib.licenses; [
-      gpl3
-      lgpl21Plus
-      mit
-    ];
-  };
-})
diff --git a/pkgs/by-name/li/libhx/package.nix b/pkgs/by-name/li/libhx/package.nix
new file mode 100644
index 000000000000..b944d878d3d7
--- /dev/null
+++ b/pkgs/by-name/li/libhx/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  autoreconfHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libhx";
+  version = "5.3";
+
+  src = fetchFromCodeberg {
+    tag = "v${finalAttrs.version}";
+    owner = "jengelh";
+    repo = "libhx";
+    hash = "sha256-q9cIZhQx1BjD7Py0VEevKwFflJ1cdFn9RcW6q52t/h8=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://inai.de/projects/libhx/";
+    longDescription = ''
+      libHX is a C library (with some C++ bindings available) that provides data structures
+      and functions commonly needed, such as maps, deques, linked lists, string formatting
+      and autoresizing, option and config file parsing, type checking casts and more.
+    '';
+    changelog = "https://codeberg.org/jengelh/libhx/src/branch/master/doc/changelog.rst";
+    maintainers = with lib.maintainers; [ chillcicada ];
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      gpl3
+      lgpl21Plus
+      mit
+    ];
+  };
+})
diff --git a/pkgs/by-name/pa/pam_mount/package.nix b/pkgs/by-name/pa/pam_mount/package.nix
index 3906ea4f1980..dd5dc5c698e6 100644
--- a/pkgs/by-name/pa/pam_mount/package.nix
+++ b/pkgs/by-name/pa/pam_mount/package.nix
@@ -6,7 +6,7 @@
   perl,
   pkg-config,
   pam,
-  libHX,
+  libhx,
   libxml2,
   pcre2,
   openssl,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cryptsetup
-    libHX
+    libhx
     libxml2
     openssl
     pam
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..8eb0121c5c6f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -982,6 +982,7 @@ mapAliases {
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
+  libHX = libhx; # Added 2026-02-08
   libICE = libice; # Added 2026-02-04
   libiconv-darwin = throw "'libiconv-darwin' has been renamed to/replaced by 'darwin.libiconv'"; # Converted to throw 2025-10-27
   libixp_hg = throw "'libixp_hg' has been renamed to/replaced by 'libixp'"; # Converted to throw 2025-10-27
