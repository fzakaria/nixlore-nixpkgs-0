From: "AureliusGemini" <93374856+AureliusGemini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kate-discord-rpc: init at 0-unstable-2026-03-17
Date: Tue, 01 Dec 2026 09:10:41 +0000
Message-ID: <596027.patch.8e2ebf34306b@nixpkgs.nixlore.dev>
In-Reply-To: <596027@nixpkgs.nixlore.dev>
References: <596027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596027/commits/8e2ebf34306ba934d1793e43b7ded0fc18362acf
X-GitHub-Login: AureliusGemini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kate-discord-rpc/package.nix | 47 ++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ka/kate-discord-rpc/package.nix

diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
new file mode 100644
index 000000000000..8b01b4184b0c
--- /dev/null
+++ b/pkgs/by-name/ka/kate-discord-rpc/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  rapidjson,
+}:
+
+stdenv.mkDerivation {
+  pname = "kate-discord-rpc";
+  version = "0-unstable-2026-03-18";
+
+  src = fetchFromGitHub {
+    owner = "leia-uwu";
+    repo = "kate-discord-rpc";
+    rev = "93a14a03887540f819b3b4885fd8c789aee05b19";
+    hash = "sha256-TWMYy6oeFJZ1WTS9tNQLk9RcRBwkvVrZy9kVU2Kr90s=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.ktexteditor
+    kdePackages.kcoreaddons
+    kdePackages.kconfig
+    kdePackages.ki18n
+    kdePackages.qtbase
+    rapidjson
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Discord Rich Presence plugin for KDE Kate";
+    homepage = "https://github.com/leia-uwu/kate-discord-rpc";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.AureliusGemini ];
+    platforms = lib.platforms.linux;
+  };
+}
