From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepods: init at 0.1.0
Date: Sun, 30 Nov 2025 14:29:17 +0000
Message-ID: <466578.patch.2bec4c629bba@nixpkgs.nixlore.dev>
In-Reply-To: <466578@nixpkgs.nixlore.dev>
References: <466578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466578/commits/2bec4c629bba882bcde6fd6cb062176a7425a04c
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librepods/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/li/librepods/package.nix

diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
new file mode 100644
index 000000000000..d5e6927466c9
--- /dev/null
+++ b/pkgs/by-name/li/librepods/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  openssl,
+  libpulseaudio,
+  pkg-config,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "librepods";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "kavishdevar";
+    repo = "librepods";
+    rev = "linux-v${finalAttrs.version}";
+    hash = "sha256-HHF14I6mpCHsRcSzQmrZhGeCGr+1oNCK4esOjVu4M+E=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/linux";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtconnectivity
+    qt6.qtmultimedia
+    qt6.qtdeclarative
+    openssl
+    libpulseaudio
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=linux-v([\\d\\.]+)" ];
+  };
+
+  meta = {
+    description = "Open-source AirPods integration for Linux";
+    homepage = "https://github.com/kavishdevar/librepods";
+    changelog = "https://github.com/kavishdevar/librepods/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ shgew ];
+    platforms = lib.platforms.linux;
+    mainProgram = "librepods";
+  };
+})
