From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tether: 0.2.19 -> 0.2.34
Date: Fri, 18 Sep 2026 11:29:06 +0000
Message-ID: <564560.patch.9bdf7d46a19b@nixpkgs.nixlore.dev>
In-Reply-To: <564560@nixpkgs.nixlore.dev>
References: <564560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564560/commits/9bdf7d46a19b6ee991cb2481a071142d89f7a367
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zackb/tether/compare/v0.2.19...v0.2.34

Changelog: https://github.com/zackb/tether/releases/tag/v0.2.34
---
 pkgs/by-name/te/tether/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
index b892fdc168ef..30c6f05e9bd6 100644
--- a/pkgs/by-name/te/tether/package.nix
+++ b/pkgs/by-name/te/tether/package.nix
@@ -7,21 +7,22 @@
   pkg-config,
   wrapGAppsHook3,
   avahi,
-  bluez,
   gettext,
   glib,
   gtest,
   gtk-layer-shell,
   gtk3,
   libnotify,
+  libsecret,
   nlohmann_json,
   openssl,
+  procps,
   wayland,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tether";
-  version = "0.2.19";
+  version = "0.2.34";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,12 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zackb";
     repo = "tether";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3184+dHzgqh+QrdaCCBtQEzNmoJq03rl6wf0FTK1TTc=";
+    hash = "sha256-j75CGrGtoLYTJXsZ/dgBQU1x3Avq2SdJVNvBx9ycQ3w=";
   };
 
   postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail '"''${PROJECT_VERSION}-unknown"' '"${finalAttrs.version}"'
+    substituteInPlace packaging/systemd/tetherd.service.in \
+      --replace-fail /usr/bin/pkill ${lib.getExe' procps "pkill"}
   '';
 
   nativeBuildInputs = [
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-layer-shell
     gtk3
     libnotify
+    libsecret
     openssl
     wayland
   ];
@@ -59,14 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
+    (lib.cmakeFeature "TETHER_VERSION" finalAttrs.version)
     (lib.cmakeFeature "CHROME_MESSAGING_DIR" "etc/chromium/native-messaging-hosts")
     (lib.cmakeFeature "GOOGLE_CHROME_MESSAGING_DIR" "etc/opt/chrome/native-messaging-hosts")
-    (lib.cmakeFeature "BLUETOOTHD_PATH" "${bluez}/libexec/bluetooth/bluetoothd")
     (lib.cmakeBool "TETHER_BUILD_EXTENSIONS" false)
   ];
 
   doCheck = true;
-  enableParallelChecking = false;
 
   passthru.updateScript = nix-update-script { };
 
