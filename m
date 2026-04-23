From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] re-appintentsmetadataprocessor: init at 1.0.0
Date: Thu, 23 Apr 2026 16:49:45 +0000
Message-ID: <512835.patch.b3564f735832@nixpkgs.nixlore.dev>
In-Reply-To: <512835@nixpkgs.nixlore.dev>
References: <512835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512835/commits/b3564f7358320369ed0a93efc1d9e4f8e14fa601
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/re/re-appintentsmetadataprocessor/package.nix

diff --git a/pkgs/by-name/re/re-appintentsmetadataprocessor/package.nix b/pkgs/by-name/re/re-appintentsmetadataprocessor/package.nix
new file mode 100644
index 000000000000..b0aeb3aa66d8
--- /dev/null
+++ b/pkgs/by-name/re/re-appintentsmetadataprocessor/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromCodeberg,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "re-appintentsmetadataprocessor";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "viraptor";
+    repo = "re-appintentsmetadataprocessor";
+    tag = finalAttrs.version;
+    hash = "sha256-yZZd1j1V9hNFg1zZmXoNwDi9aueoEIqnptS+NityGlg=";
+  };
+
+  cargoHash = "sha256-mkev7O6eO2ddFoP3Gm6r+2kllnz2c9HiYADjFZXQIHo=";
+
+  meta = {
+    mainProgram = "appintentsmetadataprocessor";
+    description = "Open reimplementation of Apple's appintentsmetadataprocessor";
+    homepage = "https://codeberg.org/viraptor/re-appintentsmetadataprocessor";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ viraptor ];
+    platforms = lib.platforms.unix;
+  };
+})
