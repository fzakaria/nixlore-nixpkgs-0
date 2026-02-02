From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] shairplay: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:05 +0000
Message-ID: <486114.patch.76b40726e4a3@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/76b40726e4a376cfd1210e23e92ba74fa972f789
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/sh/shairplay/package.nix | 49 +++++++++++++++++++++++++++
 pkgs/servers/shairplay/default.nix    | 49 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/sh/shairplay/package.nix
 delete mode 100644 pkgs/servers/shairplay/default.nix

diff --git a/pkgs/by-name/sh/shairplay/package.nix b/pkgs/by-name/sh/shairplay/package.nix
new file mode 100644
index 000000000000..560bf9964fe1
--- /dev/null
+++ b/pkgs/by-name/sh/shairplay/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  avahi-compat,
+  libao,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "shairplay-unstable";
+  version = "2018-08-24";
+
+  src = fetchFromGitHub {
+    owner = "juhovh";
+    repo = "shairplay";
+    rev = "096b61ad14c90169f438e690d096e3fcf87e504e";
+    sha256 = "02xkd9al79pbqh8rhzz5w99vv43jg5vqkqg7kxsw8c8sz9di9wsa";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    avahi-compat
+    libao
+  ];
+
+  enableParallelBuilding = true;
+
+  # the build will fail without complaining about a reference to /tmp
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf \
+      --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}:$out/lib" \
+      $out/bin/shairplay
+  '';
+
+  meta = {
+    inherit (finalAttrs.src.meta) homepage;
+    description = "Apple AirPlay and RAOP protocol server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.unix;
+    mainProgram = "shairplay";
+  };
+})
diff --git a/pkgs/servers/shairplay/default.nix b/pkgs/servers/shairplay/default.nix
deleted file mode 100644
index d7eb009476ac..000000000000
--- a/pkgs/servers/shairplay/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  avahi,
-  libao,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "shairplay-unstable";
-  version = "2018-08-24";
-
-  src = fetchFromGitHub {
-    owner = "juhovh";
-    repo = "shairplay";
-    rev = "096b61ad14c90169f438e690d096e3fcf87e504e";
-    sha256 = "02xkd9al79pbqh8rhzz5w99vv43jg5vqkqg7kxsw8c8sz9di9wsa";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    avahi
-    libao
-  ];
-
-  enableParallelBuilding = true;
-
-  # the build will fail without complaining about a reference to /tmp
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf \
-      --set-rpath "${lib.makeLibraryPath buildInputs}:$out/lib" \
-      $out/bin/shairplay
-  '';
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Apple AirPlay and RAOP protocol server";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    platforms = lib.platforms.unix;
-    mainProgram = "shairplay";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2331737d0c8e..94776452030a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8686,8 +8686,6 @@ with pkgs;
 
   scalene = with python3Packages; toPythonApplication scalene;
 
-  shairplay = callPackage ../servers/shairplay { avahi = avahi-compat; };
-
   shairport-sync-airplay2 = shairport-sync.override {
     enableAirplay2 = true;
   };
