From: "boo15mario" <bala.alek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] access-launcher: init at 0.4.0-unstable-2026-01-08
Date: Fri, 16 Jan 2026 00:38:16 +0000
Message-ID: <480538.patch.fe759eaf977c@nixpkgs.nixlore.dev>
In-Reply-To: <480538@nixpkgs.nixlore.dev>
References: <480538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480538/commits/fe759eaf977c3da1e9a46163eb92685beaf6ffbe
X-GitHub-Login: Boo15mario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/access-launcher/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ac/access-launcher/package.nix

diff --git a/pkgs/by-name/ac/access-launcher/package.nix b/pkgs/by-name/ac/access-launcher/package.nix
new file mode 100644
index 000000000000..bfd9179efef8
--- /dev/null
+++ b/pkgs/by-name/ac/access-launcher/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "access-launcher";
+  version = "0.4.0-unstable-2026-01-08";
+
+  src = fetchFromGitHub {
+    owner = "boo15mario";
+    repo = "access-launcher";
+    rev = "b8e047528c2d91ae6bbc6f31031d1e67908d8f6c";
+    hash = "sha256-ScpC6uOZ06UTzyI8Zkp1qsPnG2zllklM5KefkbJdwiA=";
+  };
+
+  cargoHash = "sha256-Yri+MWl28/N36MPweGQBOBZSmyC3L89anXe5kwITIxY=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+  ];
+
+  meta = {
+    description = "Accessible application launcher";
+    homepage = "https://github.com/boo15mario/access-launcher";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "access-launcher";
+    platforms = lib.platforms.linux;
+  };
+}
