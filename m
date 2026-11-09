From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blackchocobo: init at 1.16.0
Date: Mon, 09 Nov 2026 01:46:49 +0000
Message-ID: <585216.patch.b34fbf69a3ae@nixpkgs.nixlore.dev>
In-Reply-To: <585216@nixpkgs.nixlore.dev>
References: <585216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585216/commits/b34fbf69a3aedc8e74b9109caa7ae3dbe119a32a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackchocobo/package.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bl/blackchocobo/package.nix

diff --git a/pkgs/by-name/bl/blackchocobo/package.nix b/pkgs/by-name/bl/blackchocobo/package.nix
new file mode 100644
index 000000000000..f81a8b2e397c
--- /dev/null
+++ b/pkgs/by-name/bl/blackchocobo/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  ff7tk,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "blackchocobo";
+  version = "1.16.0";
+
+  src = fetchFromGitHub {
+    owner = "sithlord48";
+    repo = "blackchocobo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PdxgGkXEvRbhZs52WLembJsGKi6boxIDRmVimKwwR7w=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    ff7tk
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Save editor for Final Fantasy VII";
+    homepage = "https://github.com/sithlord48/blackchocobo";
+    changelog = "https://github.com/sithlord48/blackchocobo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    mainProgram = "blackchocobo";
+    platforms = lib.platforms.linux;
+  };
+})
