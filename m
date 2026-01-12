From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] geoip: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:46 +0000
Message-ID: <479415.patch.a65d7c1b41ea@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/a65d7c1b41ea49d9a3cc86febdf0f347015597bf
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ge/geoip/package.nix            | 54 ++++++++++++++++++++
 pkgs/development/libraries/geoip/default.nix | 54 --------------------
 pkgs/top-level/all-packages.nix              |  4 +-
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ge/geoip/package.nix
 delete mode 100644 pkgs/development/libraries/geoip/default.nix

diff --git a/pkgs/by-name/ge/geoip/package.nix b/pkgs/by-name/ge/geoip/package.nix
new file mode 100644
index 000000000000..5ee72cc8f719
--- /dev/null
+++ b/pkgs/by-name/ge/geoip/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  drvName ? "geoip",
+
+  # in geoipDatabase, you can insert a package defining
+  # "${geoipDatabase}/share/GeoIP" e.g. geolite-legacy
+  geoipDatabase ? "/var/lib/geoip-databases",
+}:
+
+let
+  dataDir =
+    if lib.isDerivation geoipDatabase then "${toString geoipDatabase}/share/GeoIP" else geoipDatabase;
+
+in
+stdenv.mkDerivation rec {
+  pname = drvName;
+  version = "1.6.12";
+
+  src = fetchFromGitHub {
+    owner = "maxmind";
+    repo = "geoip-api-c";
+    rev = "v${version}";
+    sha256 = "0ixyp3h51alnncr17hqp1p0rlqz9w69nlhm60rbzjjz3vjx52ajv";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  # Cross compilation shenanigans
+  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "ac_cv_func_malloc_0_nonnull=yes"
+    "ac_cv_func_realloc_0_nonnull=yes"
+  ];
+
+  # Fix up the default data directory
+  postConfigure = ''
+    find . -name Makefile.in -exec sed -i -r 's#^pkgdatadir\s*=.+$#pkgdatadir = ${dataDir}#' {} \;
+  '';
+
+  passthru = { inherit dataDir; };
+
+  meta = {
+    description = "API for GeoIP/Geolocation databases";
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      raskin
+    ];
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.unix;
+    homepage = "https://www.maxmind.com";
+  };
+}
diff --git a/pkgs/development/libraries/geoip/default.nix b/pkgs/development/libraries/geoip/default.nix
deleted file mode 100644
index 5ee72cc8f719..000000000000
--- a/pkgs/development/libraries/geoip/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  drvName ? "geoip",
-
-  # in geoipDatabase, you can insert a package defining
-  # "${geoipDatabase}/share/GeoIP" e.g. geolite-legacy
-  geoipDatabase ? "/var/lib/geoip-databases",
-}:
-
-let
-  dataDir =
-    if lib.isDerivation geoipDatabase then "${toString geoipDatabase}/share/GeoIP" else geoipDatabase;
-
-in
-stdenv.mkDerivation rec {
-  pname = drvName;
-  version = "1.6.12";
-
-  src = fetchFromGitHub {
-    owner = "maxmind";
-    repo = "geoip-api-c";
-    rev = "v${version}";
-    sha256 = "0ixyp3h51alnncr17hqp1p0rlqz9w69nlhm60rbzjjz3vjx52ajv";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  # Cross compilation shenanigans
-  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "ac_cv_func_malloc_0_nonnull=yes"
-    "ac_cv_func_realloc_0_nonnull=yes"
-  ];
-
-  # Fix up the default data directory
-  postConfigure = ''
-    find . -name Makefile.in -exec sed -i -r 's#^pkgdatadir\s*=.+$#pkgdatadir = ${dataDir}#' {} \;
-  '';
-
-  passthru = { inherit dataDir; };
-
-  meta = {
-    description = "API for GeoIP/Geolocation databases";
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      raskin
-    ];
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.unix;
-    homepage = "https://www.maxmind.com";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a066bed39ca2..86272eda55f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6793,13 +6793,11 @@ with pkgs;
 
   geoclue2-with-demo-agent = geoclue2.override { withDemoAgent = true; };
 
-  geoipWithDatabase = makeOverridable (callPackage ../development/libraries/geoip) {
+  geoipWithDatabase = makeOverridable (callPackage ../by-name/ge/geoip/package.nix) {
     drvName = "geoip-tools";
     geoipDatabase = geolite-legacy;
   };
 
-  geoip = callPackage ../development/libraries/geoip { };
-
   gettext = callPackage ../development/libraries/gettext { };
 
   gdalMinimal = gdal.override {
