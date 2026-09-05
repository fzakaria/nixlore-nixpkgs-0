From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libsigcxx_{2,3}_0: move to pkgs/by-name
Date: Sat, 05 Sep 2026 06:20:49 +0000
Message-ID: <560126.patch.2af6f8803af9@nixpkgs.nixlore.dev>
In-Reply-To: <560126@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126/commits/2af6f8803af9c38cfcac7569603ad789f6cb9928
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigcxx_3_0/2.0.nix        | 51 ++++++++++++++++++
 pkgs/by-name/li/libsigcxx_3_0/package.nix    | 54 ++++++++++++++++++++
 pkgs/development/libraries/libsigcxx/2.0.nix | 51 ------------------
 pkgs/development/libraries/libsigcxx/3.0.nix | 54 --------------------
 pkgs/top-level/all-packages.nix              |  3 +-
 5 files changed, 106 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/li/libsigcxx_3_0/2.0.nix
 create mode 100644 pkgs/by-name/li/libsigcxx_3_0/package.nix
 delete mode 100644 pkgs/development/libraries/libsigcxx/2.0.nix
 delete mode 100644 pkgs/development/libraries/libsigcxx/3.0.nix

diff --git a/pkgs/by-name/li/libsigcxx_3_0/2.0.nix b/pkgs/by-name/li/libsigcxx_3_0/2.0.nix
new file mode 100644
index 000000000000..260e21855ee3
--- /dev/null
+++ b/pkgs/by-name/li/libsigcxx_3_0/2.0.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libsigc++";
+  version = "2.12.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor version}/libsigc++-${version}.tar.xz";
+    sha256 = "sha256-qdvuMjNR0Qm3ruB0qcuJyj57z4rY7e8YUfTPNZvVCEM=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libsigc++";
+      attrPath = "libsigcxx_2_0";
+      versionPolicy = "odd-unstable";
+      freeze = "2.99.1";
+    };
+  };
+
+  meta = {
+    homepage = "https://libsigcplusplus.github.io/libsigcplusplus/";
+    description = "Typesafe callback system for standard C++";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/li/libsigcxx_3_0/package.nix b/pkgs/by-name/li/libsigcxx_3_0/package.nix
new file mode 100644
index 000000000000..5a1c82cfe251
--- /dev/null
+++ b/pkgs/by-name/li/libsigcxx_3_0/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  gnome,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsigc++";
+  version = "3.8.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "libsigcplusplus";
+    repo = "libsigcplusplus";
+    tag = finalAttrs.version;
+    hash = "sha256-ZV1gcq/efFaf4MkkDZP9Z1isNqwnvUWWouVwtTnpyhc=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libsigc++";
+      attrPath = "libsigcxx_3_0";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    homepage = "https://libsigcplusplus.github.io/libsigcplusplus/";
+    changelog = "https://github.com/libsigcplusplus/libsigcplusplus/blob/${finalAttrs.src.tag}/NEWS";
+    description = "Typesafe callback system for standard C++";
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/libsigcxx/2.0.nix b/pkgs/development/libraries/libsigcxx/2.0.nix
deleted file mode 100644
index 260e21855ee3..000000000000
--- a/pkgs/development/libraries/libsigcxx/2.0.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libsigc++";
-  version = "2.12.1";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor version}/libsigc++-${version}.tar.xz";
-    sha256 = "sha256-qdvuMjNR0Qm3ruB0qcuJyj57z4rY7e8YUfTPNZvVCEM=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libsigc++";
-      attrPath = "libsigcxx_2_0";
-      versionPolicy = "odd-unstable";
-      freeze = "2.99.1";
-    };
-  };
-
-  meta = {
-    homepage = "https://libsigcplusplus.github.io/libsigcplusplus/";
-    description = "Typesafe callback system for standard C++";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/libsigcxx/3.0.nix b/pkgs/development/libraries/libsigcxx/3.0.nix
deleted file mode 100644
index 5a1c82cfe251..000000000000
--- a/pkgs/development/libraries/libsigcxx/3.0.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  meson,
-  ninja,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libsigc++";
-  version = "3.8.1";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "libsigcplusplus";
-    repo = "libsigcplusplus";
-    tag = finalAttrs.version;
-    hash = "sha256-ZV1gcq/efFaf4MkkDZP9Z1isNqwnvUWWouVwtTnpyhc=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libsigc++";
-      attrPath = "libsigcxx_3_0";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    homepage = "https://libsigcplusplus.github.io/libsigcplusplus/";
-    changelog = "https://github.com/libsigcplusplus/libsigcplusplus/blob/${finalAttrs.src.tag}/NEWS";
-    description = "Typesafe callback system for standard C++";
-    license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96c9f9e8de6e..03ed03bc3c46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6047,8 +6047,7 @@ with pkgs;
     libprom
     ;
 
-  libsigcxx_2_0 = callPackage ../development/libraries/libsigcxx/2.0.nix { };
-  libsigcxx_3_0 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
+  libsigcxx_2_0 = callPackage ../by-name/li/libsigcxx_3_0/2.0.nix { };
 
   libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
 
