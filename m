From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klaro: init at 1.0.1
Date: Fri, 09 Jan 2026 12:25:58 +0000
Message-ID: <478391.patch.8547f6113cb4@nixpkgs.nixlore.dev>
In-Reply-To: <478391@nixpkgs.nixlore.dev>
References: <478391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478391/commits/8547f6113cb4f326449d7b4b9d521b1019dca975
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klaro/package.nix | 70 +++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/kl/klaro/package.nix

diff --git a/pkgs/by-name/kl/klaro/package.nix b/pkgs/by-name/kl/klaro/package.nix
new file mode 100644
index 000000000000..fde616c46a7e
--- /dev/null
+++ b/pkgs/by-name/kl/klaro/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  qt6,
+  kdePackages,
+  nix-update-script,
+  translate-shell,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "klaro";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "DenysMb";
+    repo = "Klaro";
+    tag = finalAttrs.version;
+    hash = "sha256-XBoHWXq0F4jAFVbRUBWoDAPKgN24Z+08EKi4y39g9us=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "ecm_find_qmlmodule(org.kde.kirigami REQUIRED)" "ecm_find_qmlmodule(org.kde.kirigami)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    kdePackages.kirigami
+    kdePackages.kirigami-addons
+    kdePackages.ki18n
+    kdePackages.kcoreaddons
+    kdePackages.qqc2-desktop-style
+    kdePackages.kiconthemes
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        translate-shell
+      ]
+    }"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple and fast translation app for KDE Plasma";
+    longDescription = ''
+      A simple and fast translation app for KDE Plasma that helps you translate text between different languages.
+    '';
+    homepage = "https://github.com/DenysMb/Klaro";
+    changelog = "https://github.com/DenysMb/Klaro/releases/tag/${finalAttrs.version}";
+    mainProgram = "klaro";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      griffi-gh
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
