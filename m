From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyne: init at 1.11.4-unstable-2025-10-10
Date: Sat, 14 Nov 2026 00:22:48 +0000
Message-ID: <587907.patch.5b77dad248a2@nixpkgs.nixlore.dev>
In-Reply-To: <587907@nixpkgs.nixlore.dev>
References: <587907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587907/commits/5b77dad248a28d5493ec794b01ede92cd85e8a1b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyne/package.nix | 69 ++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyne/package.nix

diff --git a/pkgs/by-name/hy/hyne/package.nix b/pkgs/by-name/hy/hyne/package.nix
new file mode 100644
index 000000000000..60160c11657e
--- /dev/null
+++ b/pkgs/by-name/hy/hyne/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  makeWrapper,
+  nix-update-script,
+  qt6,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hyne";
+  version = "1.11.4-unstable-2025-10-10";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "myst6re";
+    repo = "hyne";
+    rev = "54cc50dc133897b9db45f9deab5167e9d14de0fc";
+    hash = "sha256-uSO04W95sOlNqBJl6zruPHI20Iouw5xzrMjdjFZK6HU=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'translations/''${RELEASE_NAME}_' 'translations/hyne_'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
+
+  buildInputs = [
+    qt6.qt5compat
+    qt6.qtbase
+    zlib
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_JP_ENCODING" true) ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    mv $out/Hyne.app $out/Applications/
+    makeWrapper $out/Applications/Hyne.app/Contents/MacOS/Hyne $out/bin/Hyne
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch"
+      "--version-regex"
+      "(\\d.*)"
+    ];
+  };
+
+  meta = {
+    description = "Final Fantasy VIII save editor";
+    homepage = "https://github.com/myst6re/hyne";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "Hyne";
+  };
+})
