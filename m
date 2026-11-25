From: "Harpaul Sidhu" <36557582+hsidhu1332@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma-smart-video-wallpaper-reborn: init at 2.17.0
Date: Wed, 25 Nov 2026 01:16:02 +0000
Message-ID: <592770.patch.9875c5581ab8@nixpkgs.nixlore.dev>
In-Reply-To: <592770@nixpkgs.nixlore.dev>
References: <592770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592770/commits/9875c5581ab85d837277d441638a19eeb58c7502
X-GitHub-Login: hsidhu1332
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-smart-video-wallpaper-reborn/package.nix

diff --git a/pkgs/by-name/pl/plasma-smart-video-wallpaper-reborn/package.nix b/pkgs/by-name/pl/plasma-smart-video-wallpaper-reborn/package.nix
new file mode 100644
index 000000000000..7254ca5445df
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-smart-video-wallpaper-reborn/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  nix-update-script,
+  glib,
+  gettext,
+  bash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma-smart-video-wallpaper-reborn";
+  version = "2.17.0";
+
+  src = fetchFromGitHub {
+    owner = "luisbocanegra";
+    repo = "plasma-smart-video-wallpaper-reborn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ACMu7/5IrF4+uLyE7AbIlicUWTuKpZAVz9B2VwXnxl0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    gettext
+  ];
+
+  buildInputs = [
+    bash
+    kdePackages.libplasma
+    kdePackages.ki18n
+    kdePackages.kcmutils
+    kdePackages.knighttime
+    kdePackages.qtdeclarative
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_PLUGIN" true)
+    (lib.cmakeBool "INSTALL_WALLPAPER" true)
+  ];
+
+  dontWrapQtApps = true;
+
+  postPatch = ''
+    substituteInPlace package/contents/ui/tools/gdbus_get_signal.sh \
+      --replace-fail 'gdbus monitor' '${lib.getExe' glib "gdbus"} monitor'
+    substituteInPlace package/contents/ui/DBusFallback.qml \
+      --replace-fail '"gdbus call' '"${lib.getExe' glib "gdbus"} call'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plasma 6 wallpaper plugin to play videos on your Desktop/Lock Screen";
+    homepage = "https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn";
+    changelog = "https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ hsidhu1332 ];
+    inherit (kdePackages.kwindowsystem.meta) platforms;
+  };
+})
