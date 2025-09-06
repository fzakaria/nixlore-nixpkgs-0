From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_089/100]_budgie-desktop:_10.9.2_=E2=86=92_10.9.3?=
Date: Sat, 06 Sep 2025 17:35:53 +0000
Message-ID: <440720.patch.37057183dda0@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/37057183dda01af71df085b250685101284ae0af
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-desktop/compare/v10.9.2...v10.9.3

Adjusted to GSD 49.

Changelog-Reviewed-By: Bobby Rong <rjl931189261@126.com>
---
 doc/release-notes/rl-2511.section.md       |  2 ++
 pkgs/by-name/bu/budgie-desktop/package.nix | 38 ++++++++--------------
 2 files changed, 16 insertions(+), 24 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 86a73b8f2d6e..628ab26e4494 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -168,6 +168,8 @@
 
 - `meilisearch_1_11` has been removed, as it is no longer supported.
 
+- `budgie-desktop` has been updated [10.9.3](https://github.com/BuddiesOfBudgie/budgie-desktop/releases/tag/v10.9.3), this changes `XDG_CURRENT_DESKTOP` from `Budgie:GNOME` to `Budgie`.
+
 - Greetd and its original greeters (`tuigreet`, `gtkgreet`, `qtgreet`, `regreet`, `wlgreet`) were moved from `greetd` namespace to top level (`greetd.tuigreet` -> `tuigreet`, `greetd.greetd` -> `greetd`, etc). The original attrs are available for compatibility as passthrus of `greetd`, but will emit a warning. They will be removed in future releases.
 
 - `carla` no longer support `gtk2` override.
diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index 71957c7f352a..78ab0acaa191 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   accountsservice,
   alsa-lib,
   budgie-screensaver,
@@ -19,10 +18,12 @@
   libcanberra-gtk3,
   libgee,
   libGL,
+  libgudev,
   libnotify,
   libpeas,
   libpulseaudio,
   libuuid,
+  libwacom,
   libwnck,
   magpie,
   libgbm,
@@ -35,6 +36,7 @@
   polkit,
   sassc,
   testers,
+  udev,
   upower,
   vala,
   validatePkgConfig,
@@ -45,14 +47,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-desktop";
-  version = "10.9.2";
+  version = "10.9.3";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-lDsQlUAa79gnM8wC5pwyquvFyEiayH4W4gD/uyC5Koo=";
+    hash = "sha256-hiDEsDV/meYMORZ4aSPD7UP28SQVcv6cM7N89fOZeT8=";
   };
 
   outputs = [
@@ -63,27 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./plugins.patch
-
-    # Adapt to libxfce4windowing v4.19.8
-    # https://github.com/BuddiesOfBudgie/budgie-desktop/pull/627
-    (fetchpatch {
-      url = "https://github.com/BuddiesOfBudgie/budgie-desktop/commit/ba8170b4f3108f9de28331b6a98a9d92bb0ed4de.patch";
-      hash = "sha256-T//1/NmaV81j0jiIYK7vEp8sgKCgF2i10D+Rk9qAAeE=";
-    })
-
-    # Resolve vala 0.56.18 compact class inheritance removal
-    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/679
-    (fetchpatch {
-      url = "https://github.com/BuddiesOfBudgie/budgie-desktop/commit/46c83b1265b4230668da472d9ef6926941678418.patch";
-      hash = "sha256-qnA8iBEctZbE86qIPudI1vMbgFy4xDWrxxej517ORws=";
-    })
-
-    # Add override for overlay-key to prevent crash with mutter-common v48-rc
-    # https://github.com/BuddiesOfBudgie/budgie-desktop/pull/683
-    (fetchpatch {
-      url = "https://github.com/BuddiesOfBudgie/budgie-desktop/commit/c24091bb424abe99ebcdd33eedd37068f735ad2a.patch";
-      hash = "sha256-4WEkscftOGZmzH7imMTmcTDPH6eHMeEhgto+R5NNlh0=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -115,14 +96,17 @@ stdenv.mkDerivation (finalAttrs: {
     libcanberra-gtk3
     libgee
     libGL
+    libgudev
     libnotify
     libpulseaudio
     libuuid
+    libwacom
     libwnck
     magpie
     libgbm
     polkit
     sassc
+    udev
     upower
     xfce.libxfce4windowing
   ];
@@ -132,6 +116,12 @@ stdenv.mkDerivation (finalAttrs: {
     libpeas
   ];
 
+  mesonFlags = [
+    # FIXME: The meson option name is confusing
+    # https://github.com/BuddiesOfBudgie/budgie-desktop/pull/739#discussion_r2359421711
+    "-Dbsd-libexecdir=${gnome-settings-daemon}/libexec"
+  ];
+
   passthru = {
     providedSessions = [ "budgie-desktop" ];
 
