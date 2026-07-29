From: "solarfire" <xatra169@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] kate-discord-rpc: init at 0-unstable-2026-03-17
Date: Wed, 29 Jul 2026 12:57:05 +0000
Message-ID: <547082.patch.c9fead457fdf@nixpkgs.nixlore.dev>
In-Reply-To: <547082@nixpkgs.nixlore.dev>
References: <547082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547082/commits/c9fead457fdf7e8b2ee3bed95567e3f309bae185
X-GitHub-Login: Xatra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kate-discord-rpc/package.nix | 47 ++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ka/kate-discord-rpc/package.nix

diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
new file mode 100644
index 000000000000..4ea411d1ce2f
--- /dev/null
+++ b/pkgs/by-name/ka/kate-discord-rpc/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  kdePackages,
+  qt6,
+  rapidjson,
+  unstableGitUpdater,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kate-discord-rpc";
+  version = "0-unstable-2026-03-17";
+
+  src = fetchFromGitHub {
+    owner = "leia-uwu";
+    repo = "kate-discord-rpc";
+    rev = "93a14a03887540f819b3b4885fd8c789aee05b19";
+    hash = "sha256-TWMYy6oeFJZ1WTS9tNQLk9RcRBwkvVrZy9kVU2Kr90s=";
+    fetchSubmodules = true;
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.kcoreaddons
+    kdePackages.kconfig
+    kdePackages.ktexteditor
+    kdePackages.kwidgetsaddons
+    kdePackages.qtbase
+    qt6.wrapQtAppsHook
+    rapidjson
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Discord Rich Presence plugin for the KDE Plasma text editor Kate";
+    homepage = "https://github.com/leia-uwu/kate-discord-rpc";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Xatra1 ];
+  };
+})
