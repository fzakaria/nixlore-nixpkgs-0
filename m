From: "thegu5" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentimelineio: rename from open-timeline-io
Date: Sun, 10 Aug 2025 05:47:04 +0000
Message-ID: <432444.patch.7d8b002104d0@nixpkgs.nixlore.dev>
In-Reply-To: <432444@nixpkgs.nixlore.dev>
References: <432444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432444/commits/7d8b002104d0754f1d85b0e538d9e3d61c5253ab
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-timeline-io/package.nix | 45 --------------------
 pkgs/by-name/op/opentimelineio/package.nix   | 45 ++++++++++++++++++++
 pkgs/kde/gear/kdenlive/default.nix           |  4 +-
 pkgs/top-level/aliases.nix                   |  1 +
 4 files changed, 48 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/op/open-timeline-io/package.nix
 create mode 100644 pkgs/by-name/op/opentimelineio/package.nix

diff --git a/pkgs/by-name/op/open-timeline-io/package.nix b/pkgs/by-name/op/open-timeline-io/package.nix
deleted file mode 100644
index a944810fd890..000000000000
--- a/pkgs/by-name/op/open-timeline-io/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  imath,
-  rapidjson,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "open-timeline-io";
-  version = "0.17.0";
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "OpenTimelineIO";
-    rev = "v${version}";
-    hash = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  propagatedBuildInputs = [
-    imath
-  ];
-
-  buildInputs = [
-    rapidjson
-  ];
-
-  cmakeFlags = [
-    "-DOTIO_DEPENDENCIES_INSTALL=0"
-    "-DOTIO_FIND_IMATH=1"
-  ];
-
-  meta = {
-    description = "Open Source API and interchange format for editorial timeline information";
-    homepage = "https://github.com/AcademySoftwareFoundation/OpenTimelineIO";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/op/opentimelineio/package.nix b/pkgs/by-name/op/opentimelineio/package.nix
new file mode 100644
index 000000000000..d309537ed0ce
--- /dev/null
+++ b/pkgs/by-name/op/opentimelineio/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  imath,
+  rapidjson,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opentimelineio";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "OpenTimelineIO";
+    rev = "v${version}";
+    hash = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    imath
+  ];
+
+  buildInputs = [
+    rapidjson
+  ];
+
+  cmakeFlags = [
+    "-DOTIO_DEPENDENCIES_INSTALL=0"
+    "-DOTIO_FIND_IMATH=1"
+  ];
+
+  meta = {
+    description = "Open Source API and interchange format for editorial timeline information";
+    homepage = "https://github.com/AcademySoftwareFoundation/OpenTimelineIO";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index eaddc66b65f2..442387782d45 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -12,7 +12,7 @@
   qtnetworkauth,
   qqc2-desktop-style,
   libv4l,
-  open-timeline-io,
+  opentimelineio,
   frei0r,
 }:
 mkKdeDerivation {
@@ -44,7 +44,7 @@ mkKdeDerivation {
     ffmpeg-full
     libv4l
     mlt
-    open-timeline-io
+    opentimelineio
   ];
 
   qtWrapperArgs = [
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 003462e80623..bc616ce90640 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1519,6 +1519,7 @@ mapAliases {
   openssl_3_0 = openssl_3; # Added 2022-06-27
   opensycl = lib.warnOnInstantiate "'opensycl' has been renamed to 'adaptivecpp'" adaptivecpp; # Added 2024-12-04
   opensyclWithRocm = lib.warnOnInstantiate "'opensyclWithRocm' has been renamed to 'adaptivecppWithRocm'" adaptivecppWithRocm; # Added 2024-12-04
+  open-timeline-io = lib.warnOnInstantiate "'open-timeline-io' has been renamed to 'opentimelineio'" opentimelineio; # Added 2025-08-10
   opentofu-ls = lib.warnOnInstantiate "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
   openvdb_11 = throw "'openvdb_11' has been removed in favor of the latest version'"; # Added 2025-05-03
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
