From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ff7tk: init at 1.3.1
Date: Mon, 09 Nov 2026 01:46:48 +0000
Message-ID: <585216.patch.1a16d0cceeba@nixpkgs.nixlore.dev>
In-Reply-To: <585216@nixpkgs.nixlore.dev>
References: <585216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585216/commits/1a16d0cceeba27765720134a25ad9f3b93955596
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ff7tk/package.nix | 72 +++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ff/ff7tk/package.nix

diff --git a/pkgs/by-name/ff/ff7tk/package.nix b/pkgs/by-name/ff/ff7tk/package.nix
new file mode 100644
index 000000000000..eaee4f516904
--- /dev/null
+++ b/pkgs/by-name/ff/ff7tk/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  zlib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ff7tk";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "sithlord48";
+    repo = "ff7tk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SeWDWzSShS6nKTSIDBc+pBLVz3JGQ4PvHb6kbllMFxk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail ':/lib:/usr/lib:/usr/local/lib:\$HOME/.local/lib:\$HOME/.local/usr/lib' ""
+    substituteInPlace src/ff7tk/ff7tkInfo.h.in \
+      --replace-fail '"/usr/share/ff7tk"' "\"$out/share/ff7tk\""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+  ];
+
+  buildInputs = [
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_ALL_CPU" false)
+    (lib.cmakeBool "DOCS" false)
+    (lib.cmakeBool "PACKAGE" false)
+    (lib.cmakeBool "TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  postInstall = ''
+    rm -r $out/lib/debug
+  '';
+
+  dontWrapQtApps = true;
+
+  doCheck = true;
+  # GZIP tests share a fixed temp file
+  enableParallelChecking = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Toolkit for making tools to edit Final Fantasy VII";
+    homepage = "https://github.com/sithlord48/ff7tk";
+    changelog = "https://github.com/sithlord48/ff7tk/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux;
+  };
+})
