From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librespot-ma: init at 0.6.0-unstable-2025-08-10
Date: Mon, 29 Sep 2025 11:22:53 +0000
Message-ID: <447147.patch.21bd89d4052d@nixpkgs.nixlore.dev>
In-Reply-To: <447147@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147/commits/21bd89d4052d0abaa90b20923f3f777b990ff736
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librespot-ma/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/li/librespot-ma/package.nix

diff --git a/pkgs/by-name/li/librespot-ma/package.nix b/pkgs/by-name/li/librespot-ma/package.nix
new file mode 100644
index 000000000000..f5e86091c206
--- /dev/null
+++ b/pkgs/by-name/li/librespot-ma/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "librespot-ma";
+  version = "0.6.0-unstable-2025-08-10";
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "librespot";
+    rev = "accecb60a16334013c0c99a5ded553794ee871b7";
+    hash = "sha256-vPiI8llXB6+ahX+iad/Ut81D3iZcTSVmYGDXXwApk/w=";
+  };
+
+  cargoHash = "sha256-Lujz2revTAok9B0hzdl8NVQ5XMRY9ACJzoQHIkIgKMg=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Fork of librespot for use in Music Assistant only";
+    homepage = "https://github.com/music-assistant/librespot";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sweenu
+      emilylange
+    ];
+    mainProgram = "librespot";
+    platforms = lib.platforms.linux;
+  };
+}
