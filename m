From: "AureliusGemini" <93374856+AureliusGemini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kate-discord-rpc: init at 0-unstable-2026-03-17
Date: Fri, 21 Aug 2026 15:29:22 +0000
Message-ID: <555102.patch.b31c23ca52b7@nixpkgs.nixlore.dev>
In-Reply-To: <555102@nixpkgs.nixlore.dev>
References: <555102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555102/commits/b31c23ca52b78912efa110c8b25b22e5493064e9
X-GitHub-Login: AureliusGemini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini <gemini-2.5-flash>
---
 pkgs/by-name/ka/kate-discord-rpc/package.nix | 47 ++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ka/kate-discord-rpc/package.nix

diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
new file mode 100644
index 000000000000..feb77d69c368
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
+  meta = with lib; {
+    description = "Discord Rich Presence plugin for KDE Kate";
+    homepage = "https://github.com/leia-uwu/kate-discord-rpc";
+    license = licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+}
