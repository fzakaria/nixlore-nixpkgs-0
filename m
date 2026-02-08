From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/52] mate.mate-user-guide: move to top-level
Date: Sun, 08 Feb 2026 21:25:20 +0000
Message-ID: <488488.patch.ae610270b0a8@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/ae610270b0a83e282028801b5b755d54273622ab
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-user-guide/package.nix   | 54 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../desktops/mate/mate-user-guide/default.nix | 54 -------------------
 3 files changed, 55 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-user-guide/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-user-guide/default.nix

diff --git a/pkgs/by-name/ma/mate-user-guide/package.nix b/pkgs/by-name/ma/mate-user-guide/package.nix
new file mode 100644
index 000000000000..35d3b97283d0
--- /dev/null
+++ b/pkgs/by-name/ma/mate-user-guide/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  itstool,
+  libxml2,
+  yelp,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-user-guide";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-user-guide-${finalAttrs.version}.tar.xz";
+    sha256 = "U+8IFPUGVEYU7WGre+UiHMjTqfFPfvlpjJD+fkYBS54=";
+  };
+
+  nativeBuildInputs = [
+    itstool
+    gettext
+    libxml2
+  ];
+
+  buildInputs = [
+    yelp
+  ];
+
+  postPatch = ''
+    substituteInPlace mate-user-guide.desktop.in.in \
+      --replace-fail "Exec=yelp" "Exec=${yelp}/bin/yelp"
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-user-guide";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "MATE User Guide";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      fdl11Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 466d74abddaf..fedd6a7d5628 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mate-user-guide = callPackage ./mate-user-guide { };
       mate-user-share = callPackage ./mate-user-share { };
       mate-utils = callPackage ./mate-utils { };
       mate-wayland-session = callPackage ./mate-wayland-session { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-terminal = lib.warnOnInstantiate "‘mate.mate-terminal’ was moved to top-level. Please use ‘pkgs.mate-terminal’ directly" pkgs.mate-terminal; # Added on 2026-02-08
   mate-themes = lib.warnOnInstantiate "‘mate.mate-themes’ was moved to top-level. Please use ‘pkgs.mate-themes’ directly" pkgs.mate-themes; # Added on 2026-02-08
   mate-tweak = lib.warnOnInstantiate "‘mate.mate-tweak’ was moved to top-level. Please use ‘pkgs.mate-tweak’ directly" pkgs.mate-tweak; # Added on 2026-02-08
+  mate-user-guide = lib.warnOnInstantiate "‘mate.mate-user-guide’ was moved to top-level. Please use ‘pkgs.mate-user-guide’ directly" pkgs.mate-user-guide; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-user-guide/default.nix b/pkgs/desktops/mate/mate-user-guide/default.nix
deleted file mode 100644
index 35d3b97283d0..000000000000
--- a/pkgs/desktops/mate/mate-user-guide/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  itstool,
-  libxml2,
-  yelp,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-user-guide";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-user-guide-${finalAttrs.version}.tar.xz";
-    sha256 = "U+8IFPUGVEYU7WGre+UiHMjTqfFPfvlpjJD+fkYBS54=";
-  };
-
-  nativeBuildInputs = [
-    itstool
-    gettext
-    libxml2
-  ];
-
-  buildInputs = [
-    yelp
-  ];
-
-  postPatch = ''
-    substituteInPlace mate-user-guide.desktop.in.in \
-      --replace-fail "Exec=yelp" "Exec=${yelp}/bin/yelp"
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-user-guide";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "MATE User Guide";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      fdl11Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
