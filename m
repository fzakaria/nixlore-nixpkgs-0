From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] re-derq: init at 1.0.1
Date: Thu, 23 Apr 2026 16:49:43 +0000
Message-ID: <512835.patch.c260267dbe0b@nixpkgs.nixlore.dev>
In-Reply-To: <512835@nixpkgs.nixlore.dev>
References: <512835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512835/commits/c260267dbe0b10ec0b5f637383cacd44cac1b2b4
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-derq/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/re/re-derq/package.nix

diff --git a/pkgs/by-name/re/re-derq/package.nix b/pkgs/by-name/re/re-derq/package.nix
new file mode 100644
index 000000000000..a242fd29ab18
--- /dev/null
+++ b/pkgs/by-name/re/re-derq/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromCodeberg,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "re-derq";
+  version = "1.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "viraptor";
+    repo = "re-derq";
+    tag = finalAttrs.version;
+    hash = "sha256-dnkxHEuFCn/QVMdTNhWtv5fh54Gald0YQCO0/LoQtCI=";
+  };
+
+  cargoHash = "sha256-KnH8jJb2rLn2LAgno+QbBg5K5NQErlvGDbhxEthwryM=";
+
+  meta = {
+    mainProgram = "derq";
+    description = "Open reimplementation of Apple's derq";
+    homepage = "https://codeberg.org/viraptor/re-derq";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ viraptor ];
+    platforms = lib.platforms.unix;
+  };
+})
