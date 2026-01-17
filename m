From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ii:_migrate_to_by-name_-_Moved_ii_from_pkgs/applica?= =?utf-8?q?tions/networking/irc/ii/_to_pkgs/by-name/ii/ii/_-_Renamed_defau?= =?utf-8?q?lt.nix_=E2=86=92_package.nix_to_follow_by-name_conventions_-_Sw?= =?utf-8?q?itched_stdenv_=E2=86=92_gccStdenv_directly_in_the_derivation_-_?= =?utf-8?q?Updated_mkDerivation_to_the_modern_finalAttrs_form_-_Converted_?= =?utf-8?q?fetchurl_sha256_=E2=86=92_hash_=3D_style_-_Removed_ii_from_all-?= =?utf-8?q?packages.nix_(auto-discovered_via_by-name)?=
Date: Sat, 17 Jan 2026 02:31:23 +0000
Message-ID: <480885.patch.6d6ac15272e2@nixpkgs.nixlore.dev>
In-Reply-To: <480885@nixpkgs.nixlore.dev>
References: <480885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480885/commits/6d6ac15272e2b617b359a6a209523ea1a7c1be38
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/ii/default.nix             | 27 -------------------
 pkgs/by-name/ii/ii/package.nix                | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 27 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/ii/default.nix
 create mode 100644 pkgs/by-name/ii/ii/package.nix

diff --git a/pkgs/applications/networking/irc/ii/default.nix b/pkgs/applications/networking/irc/ii/default.nix
deleted file mode 100644
index fbab300a60bb..000000000000
--- a/pkgs/applications/networking/irc/ii/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ii";
-  version = "2.0";
-
-  src = fetchurl {
-    url = "https://dl.suckless.org/tools/${pname}-${version}.tar.gz";
-    sha256 = "sha256-T2evzSCMB5ObiKrb8hSXpwKtCgf5tabOhh+fOf/lQls=";
-  };
-
-  makeFlags = [ "CC:=$(CC)" ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    homepage = "https://tools.suckless.org/ii/";
-    license = lib.licenses.mit;
-    description = "Irc it, simple FIFO based irc client";
-    mainProgram = "ii";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ii/ii/package.nix b/pkgs/by-name/ii/ii/package.nix
new file mode 100644
index 000000000000..4e4133a246d2
--- /dev/null
+++ b/pkgs/by-name/ii/ii/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+}:
+
+gccStdenv.mkDerivation (finalAttrs: {
+  pname = "ii";
+  version = "2.0";
+
+  src = fetchurl {
+    url = "https://dl.suckless.org/tools/ii-${finalAttrs.version}.tar.gz";
+    hash = "sha256-T2evzSCMB5ObiKrb8hSXpwKtCgf5tabOhh+fOf/lQls=";
+  };
+
+  makeFlags = [ "CC:=$(CC)" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    homepage = "https://tools.suckless.org/ii/";
+    license = lib.licenses.mit;
+    description = "Irc it, simple FIFO based irc client";
+    mainProgram = "ii";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 566cb5480b7c..7e496e710e57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10783,10 +10783,6 @@ with pkgs;
 
   wmfocus = callPackage ../applications/window-managers/i3/wmfocus.nix { };
 
-  ii = callPackage ../applications/networking/irc/ii {
-    stdenv = gccStdenv;
-  };
-
   ikiwiki = callPackage ../applications/misc/ikiwiki {
     inherit
       (perlPackages.override {
