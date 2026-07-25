From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: init at 1.9.7
Date: Sat, 25 Jul 2026 13:04:37 +0000
Message-ID: <545601.patch.0e7a2df1cd5d@nixpkgs.nixlore.dev>
In-Reply-To: <545601@nixpkgs.nixlore.dev>
References: <545601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545601/commits/0e7a2df1cd5d55bc28ab263309f208cd48400021
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 84 ++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ve/vermouth/package.nix

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
new file mode 100644
index 000000000000..a59bc02c8c26
--- /dev/null
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  nix-update-script,
+  kdePackages,
+  qt6,
+  SDL2,
+  versionCheckHook,
+  umu-launcher,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vermouth";
+  version = "1.9.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "dekomote";
+    repo = "vermouth";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hcsvTvvuzuqTGgOdWt3sxyoJqjZjlUPlnlYJUgNpV4g=";
+  };
+
+  patches = [
+    # backport fix for desktop file generation
+    # FIXME: remove in next update
+    (fetchpatch {
+      url = "https://github.com/dekomote/vermouth/commit/436a201091505c142a88848135fe04e1ec996a1a.diff";
+      hash = "sha256-fIgcewbJOpi+qHPgOJRCr+67RbziPPGP4sC1dclydgQ=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qtbase
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+
+    kdePackages.extra-cmake-modules
+    kdePackages.kcoreaddons
+    kdePackages.ki18n
+    kdePackages.kirigami
+    kdePackages.qqc2-desktop-style
+
+    SDL2
+  ];
+
+  preFixup = ''
+    patchelf --add-needed ${SDL2}/lib/libSDL2-2.0.so.0 $out/bin/vermouth
+  '';
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${umu-launcher}/bin"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  env.QT_QPA_PLATFORM = "offscreen";
+  versionCheckKeepEnvironment = [ "QT_QPA_PLATFORM" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Game and app launcher for Linux - native, Windows, and retro. KDE-first, lightweight, no frills";
+    homepage = "https://github.com/dekomote/vermouth";
+    changelog = "https://github.com/dekomote/vermouth/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ k900 ];
+    mainProgram = "vermouth";
+    platforms = lib.platforms.all;
+  };
+})
