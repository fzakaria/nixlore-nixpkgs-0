From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrome-token-signing: migrate to pkgs/by-name
Date: Sat, 30 May 2026 18:20:31 +0000
Message-ID: <526060.patch.d48e349d2fb6@nixpkgs.nixlore.dev>
In-Reply-To: <526060@nixpkgs.nixlore.dev>
References: <526060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526060/commits/d48e349d2fb67ac5a416dba9a2f9961db3334de1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chrome-token-signing/package.nix       | 54 ++++++++++++++++++
 .../security/chrome-token-signing/default.nix | 55 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ch/chrome-token-signing/package.nix
 delete mode 100644 pkgs/tools/security/chrome-token-signing/default.nix

diff --git a/pkgs/by-name/ch/chrome-token-signing/package.nix b/pkgs/by-name/ch/chrome-token-signing/package.nix
new file mode 100644
index 000000000000..c4fe48cf8a5e
--- /dev/null
+++ b/pkgs/by-name/ch/chrome-token-signing/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  qt5,
+  pcsclite,
+  opensc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "chrome-token-signing";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "open-eid";
+    repo = "chrome-token-signing";
+    rev = "v${version}";
+    sha256 = "sha256-wKy/RVR7jx5AkMJgHXsuV+jlzyfH5nDRggcIUgh2ML4=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt5.qmake
+    pcsclite
+  ];
+  dontUseQmakeConfigure = true;
+
+  patchPhase = ''
+    substituteInPlace host-linux/ee.ria.esteid.json --replace /usr $out
+    # TODO: macos
+    substituteInPlace host-shared/PKCS11Path.cpp \
+      --replace opensc-pkcs11.so ${opensc}/lib/pkcs11/opensc-pkcs11.so
+  '';
+
+  installPhase = ''
+    install -D -t $out/bin host-linux/chrome-token-signing
+    # TODO: wire these up
+    install -D -t $out/etc/chromium/native-messaging-hosts host-linux/ee.ria.esteid.json
+    install -D -t $out/lib/mozilla/native-messaging-hosts host-linux/ff/ee.ria.esteid.json
+  '';
+
+  meta = {
+    description = "Chrome and Firefox extension for signing with your eID on the web";
+    mainProgram = "chrome-token-signing";
+    homepage = "https://github.com/open-eid/chrome-token-signing/wiki";
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.mmahut ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/security/chrome-token-signing/default.nix b/pkgs/tools/security/chrome-token-signing/default.nix
deleted file mode 100644
index a32680b02f4a..000000000000
--- a/pkgs/tools/security/chrome-token-signing/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  wrapQtAppsHook,
-  qmake,
-  pcsclite,
-  opensc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "chrome-token-signing";
-  version = "1.1.5";
-
-  src = fetchFromGitHub {
-    owner = "open-eid";
-    repo = "chrome-token-signing";
-    rev = "v${version}";
-    sha256 = "sha256-wKy/RVR7jx5AkMJgHXsuV+jlzyfH5nDRggcIUgh2ML4=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qmake
-    pcsclite
-  ];
-  dontUseQmakeConfigure = true;
-
-  patchPhase = ''
-    substituteInPlace host-linux/ee.ria.esteid.json --replace /usr $out
-    # TODO: macos
-    substituteInPlace host-shared/PKCS11Path.cpp \
-      --replace opensc-pkcs11.so ${opensc}/lib/pkcs11/opensc-pkcs11.so
-  '';
-
-  installPhase = ''
-    install -D -t $out/bin host-linux/chrome-token-signing
-    # TODO: wire these up
-    install -D -t $out/etc/chromium/native-messaging-hosts host-linux/ee.ria.esteid.json
-    install -D -t $out/lib/mozilla/native-messaging-hosts host-linux/ff/ee.ria.esteid.json
-  '';
-
-  meta = {
-    description = "Chrome and Firefox extension for signing with your eID on the web";
-    mainProgram = "chrome-token-signing";
-    homepage = "https://github.com/open-eid/chrome-token-signing/wiki";
-    license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.mmahut ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d0e11e21108..07d492a813d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11749,8 +11749,6 @@ with pkgs;
   vdrPlugins = recurseIntoAttrs (callPackage ../applications/video/vdr/plugins.nix { });
   wrapVdr = callPackage ../applications/video/vdr/wrapper.nix { };
 
-  chrome-token-signing = libsForQt5.callPackage ../tools/security/chrome-token-signing { };
-
   phonetisaurus = callPackage ../development/libraries/phonetisaurus {
     # https://github.com/AdolfVonKleist/Phonetisaurus/issues/70
     openfst = openfst.overrideAttrs rec {
