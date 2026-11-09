From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] makoureactor: init at 2.2.0
Date: Mon, 09 Nov 2026 01:46:50 +0000
Message-ID: <585216.patch.213a148dfc19@nixpkgs.nixlore.dev>
In-Reply-To: <585216@nixpkgs.nixlore.dev>
References: <585216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585216/commits/213a148dfc190e3da8b83392fc38d0795e6bbfcd
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makoureactor/package.nix | 59 ++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ma/makoureactor/package.nix

diff --git a/pkgs/by-name/ma/makoureactor/package.nix b/pkgs/by-name/ma/makoureactor/package.nix
new file mode 100644
index 000000000000..1737323a13fe
--- /dev/null
+++ b/pkgs/by-name/ma/makoureactor/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  ff7tk,
+  zlib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "makoureactor";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "myst6re";
+    repo = "makoureactor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iRRR7cL/0ZjRaewn4wD7r/FRh7niJRAKXjdFGvz6noI=";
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
+    zlib
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "CLI" true) ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/makoureactor";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Final Fantasy VII field archive editor";
+    homepage = "https://github.com/myst6re/makoureactor";
+    changelog = "https://github.com/myst6re/makoureactor/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    mainProgram = "Makou_Reactor";
+    platforms = lib.platforms.linux;
+  };
+})
