From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] linyaps-web-store-installer: init at 1.6.8
Date: Tue, 07 Oct 2025 17:44:13 +0000
Message-ID: <449581.patch.db6294f4faed@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/db6294f4faedc447c165a970a072ef2a1cdb96d9
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linyaps-web-store-installer/package.nix   | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/li/linyaps-web-store-installer/package.nix

diff --git a/pkgs/by-name/li/linyaps-web-store-installer/package.nix b/pkgs/by-name/li/linyaps-web-store-installer/package.nix
new file mode 100644
index 000000000000..649e9002c5f2
--- /dev/null
+++ b/pkgs/by-name/li/linyaps-web-store-installer/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linyaps-web-store-installer";
+  version = "1.6.8";
+
+  src = fetchFromGitHub {
+    owner = "OpenAtom-Linyaps";
+    repo = "linyaps-web-store-installer";
+    rev = finalAttrs.version;
+    hash = "sha256-KbtGoXzxZmo6x1bvzDZbwp/wl+dBojB6E+K87CAkI7g=";
+  };
+
+  postPatch = ''
+    substituteInPlace ll-installer/space.linglong.Installer.desktop \
+      --replace-fail "Exec=/usr/bin/ll-installer" "Exec=$out/bin/ll-installer"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  meta = {
+    description = "URI Handler for Linyaps Web Store";
+    homepage = "https://github.com/OpenAtom-Linyaps/linyaps-web-store-installer";
+    changelog = "https://github.com/OpenAtom-Linyaps/linyaps-web-store-installer/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ hhr2020 ];
+    mainProgram = "ll-installer";
+    platforms = lib.platforms.linux;
+  };
+})
