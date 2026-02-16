From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wifi-manager: init at 0-unstable-2026-02-16
Date: Mon, 16 Feb 2026 20:14:42 +0000
Message-ID: <491136.patch.165b4a56fbc2@nixpkgs.nixlore.dev>
In-Reply-To: <491136@nixpkgs.nixlore.dev>
References: <491136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491136/commits/165b4a56fbc2191387104e1833f9bebe6ae17e5a
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wifi-manager/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/wi/wifi-manager/package.nix

diff --git a/pkgs/by-name/wi/wifi-manager/package.nix b/pkgs/by-name/wi/wifi-manager/package.nix
new file mode 100644
index 000000000000..c1a6e35c276b
--- /dev/null
+++ b/pkgs/by-name/wi/wifi-manager/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  gtk4-layer-shell,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wifi-manager";
+  version = "0-unstable-2026-02-16";
+
+  src = fetchFromGitHub {
+    owner = "Vijay-papanaboina";
+    repo = "wifi-manager";
+    rev = "80f09c6cdc4aa2dc5bc05cd80bc37aca30e5c5a7";
+    hash = "sha256-3L9kQJL8hnWNf6B2QmM/n7awvm0e6RtiCOIakDP3bpo=";
+  };
+
+  cargoHash = "sha256-CawPC9tkUy1npLmvCL71PzEf0fcJwMsOsIVAHsHwTUk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+  ];
+
+  meta = {
+    description = "Lightweight native WiFi manager for Wayland compositors";
+    homepage = "https://github.com/Vijay-papanaboina/wifi-manager";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ imalison ];
+    mainProgram = "wifi-manager";
+    platforms = lib.platforms.linux;
+  };
+})
