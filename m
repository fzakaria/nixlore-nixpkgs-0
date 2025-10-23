From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixbit: init at 0.1.5
Date: Thu, 23 Oct 2025 07:18:01 +0000
Message-ID: <454801.patch.6e978ef038fd@nixpkgs.nixlore.dev>
In-Reply-To: <454801@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801/commits/6e978ef038fd84b97a83bed721ccdc7f8c1a1d5e
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/ni/nixbit/package.nix | 63 ++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixbit/package.nix

diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
new file mode 100644
index 000000000000..5c507514b6d7
--- /dev/null
+++ b/pkgs/by-name/ni/nixbit/package.nix
@@ -0,0 +1,63 @@
+{
+  cmake,
+  fetchFromGitHub,
+  installShellFiles,
+  kdePackages,
+  lib,
+  libgit2,
+  ninja,
+  pkg-config,
+  qt6,
+  stdenv,
+  xvfb-run,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixbit";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "pbek";
+    repo = "nixbit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DpjLPvmn61rEn6ui8cFfqeZEPYGyCUVVP/V7mQw1l5Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+    kdePackages.extra-cmake-modules
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ xvfb-run ];
+
+  buildInputs = [
+    kdePackages.kconfig
+    kdePackages.kcoreaddons
+    kdePackages.ki18n
+    kdePackages.kirigami
+    libgit2
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtwayland
+  ];
+
+  # Install shell completion on Linux (with xvfb-run)
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd nixbit \
+      --bash <(xvfb-run $out/bin/nixbit --completion-bash) \
+      --fish <(xvfb-run $out/bin/nixbit --completion-fish)
+  '';
+
+  meta = with lib; {
+    description = "KDE Plasma application to update your NixOS system from a git repository";
+    homepage = "https://github.com/pbek/nixbit";
+    changelog = "https://github.com/pbek/nixbit/releases/tag/v${finalAttrs.version}";
+    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pbek ];
+    platforms = platforms.linux;
+    mainProgram = "nixbit";
+  };
+})
