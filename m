From: "Pasquale Di Maria" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kate-code: init at 0-unstable-2026-03-07
Date: Mon, 22 Jun 2026 22:07:07 +0000
Message-ID: <534405.patch.4a17b56d8e6e@nixpkgs.nixlore.dev>
In-Reply-To: <534405@nixpkgs.nixlore.dev>
References: <534405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534405/commits/4a17b56d8e6e8ca9901ca80e589433586b921122
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kate-code/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ka/kate-code/package.nix

diff --git a/pkgs/by-name/ka/kate-code/package.nix b/pkgs/by-name/ka/kate-code/package.nix
new file mode 100644
index 000000000000..b27cf4c91f04
--- /dev/null
+++ b/pkgs/by-name/ka/kate-code/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kate-code";
+  version = "0-unstable-2026-03-07";
+
+  src = fetchFromGitHub {
+    owner = "undefinedopcode";
+    repo = "kate-code";
+    rev = "e422f681e205d24ff69d75acf28fad2f7c3d6a9a";
+    hash = "sha256-pxQN47GrqRpGjS2TPCtWmjCMqhJ3qlODuEln17aLkvA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.ktexteditor
+    kdePackages.ki18n
+    kdePackages.kcoreaddons
+    kdePackages.qtwebengine
+    kdePackages.kpty
+    kdePackages.kxmlgui
+  ];
+
+  meta = {
+    description = "A Claude Code plugin for the Kate Editor leveraging Zed Industries claude-code-acp";
+    homepage = "https://github.com/undefinedopcode/kate-code";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pasqui23 ];
+    mainProgram = "kate-code";
+    platforms = lib.platforms.all;
+  };
+})
