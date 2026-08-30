From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tether: init at 0.2.18
Date: Sun, 30 Aug 2026 13:44:12 +0000
Message-ID: <558037.patch.19383a27c6ae@nixpkgs.nixlore.dev>
In-Reply-To: <558037@nixpkgs.nixlore.dev>
References: <558037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558037/commits/19383a27c6ae0adeece7ae832957b4cb1185f702
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tether/package.nix | 82 ++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/te/tether/package.nix

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
new file mode 100644
index 000000000000..ff53b81fc7a2
--- /dev/null
+++ b/pkgs/by-name/te/tether/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  avahi,
+  bluez,
+  gettext,
+  glib,
+  gtest,
+  gtk-layer-shell,
+  gtk3,
+  libnotify,
+  nlohmann_json,
+  openssl,
+  wayland,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tether";
+  version = "0.2.18";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "zackb";
+    repo = "tether";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ygevoa/gEt80HyRYeWmVGDIwi4Eyl8XVz/RABcGK03Q=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '"''${PROJECT_VERSION}-unknown"' '"${finalAttrs.version}"'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    avahi
+    glib
+    gtk-layer-shell
+    gtk3
+    libnotify
+    openssl
+    wayland
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
+    (lib.cmakeFeature "CHROME_MESSAGING_DIR" "etc/chromium/native-messaging-hosts")
+    (lib.cmakeFeature "GOOGLE_CHROME_MESSAGING_DIR" "etc/opt/chrome/native-messaging-hosts")
+    (lib.cmakeFeature "BLUETOOTHD_PATH" "${bluez}/libexec/bluetooth/bluetoothd")
+    (lib.cmakeBool "TETHER_BUILD_EXTENSIONS" false)
+  ];
+
+  doCheck = true;
+  enableParallelChecking = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux + iPhone Continuity / iMessage / SMS";
+    homepage = "https://github.com/zackb/tether";
+    changelog = "https://github.com/zackb/tether/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+    mainProgram = "tether";
+    platforms = lib.platforms.linux;
+  };
+})
