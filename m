From: "Matthias Ahouansou" <matthias@ahouansou.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emoji-runner: init at 3.0.5
Date: Tue, 13 Jan 2026 20:57:06 +0000
Message-ID: <479812.patch.f6aa2a624175@nixpkgs.nixlore.dev>
In-Reply-To: <479812@nixpkgs.nixlore.dev>
References: <479812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479812/commits/f6aa2a624175689cbefbf894978ff655aedf1f4d
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emoji-runner/package.nix | 56 ++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/em/emoji-runner/package.nix

diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
new file mode 100644
index 000000000000..28d53d956ea2
--- /dev/null
+++ b/pkgs/by-name/em/emoji-runner/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  nix-update-script,
+  gettext,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "emoji-runner";
+  version = "3.0.5";
+
+  src = fetchFromGitHub {
+    owner = "alex1701c";
+    repo = "EmojiRunner";
+    tag = finalAttrs.version;
+    hash = "sha256-Rt7Z0uEbzqRKxV1EpDr//RYaVr3D+Nj+7JS3EAO+hsM=";
+  };
+
+  dontWrapQtApps = true;
+
+  buildInputs = with kdePackages; [
+    ki18n
+    kservice
+    krunner
+    ktextwidgets
+    kcmutils
+    kconfigwidgets
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    kdePackages.extra-cmake-modules
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+    "-DBUILD_WITH_QT6=ON"
+    "-DQT_MAJOR_VERSION=6"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/alex1701c/EmojiRunner/releases/tag/${finalAttrs.version}";
+    description = "Search for emojis in Krunner and copy/paste them";
+    homepage = "https://github.com/alex1701c/EmojiRunner";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ Kladki ];
+    inherit (kdePackages.krunner.meta) platforms;
+  };
+})
