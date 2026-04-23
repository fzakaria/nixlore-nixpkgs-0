From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] re-intentbuilderc: init at 1.0.2
Date: Thu, 23 Apr 2026 16:49:44 +0000
Message-ID: <512835.patch.c712f79f676e@nixpkgs.nixlore.dev>
In-Reply-To: <512835@nixpkgs.nixlore.dev>
References: <512835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512835/commits/c712f79f676e9e4eabef37016d20fda7b5c4cfbb
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-intentbuilderc/package.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/re/re-intentbuilderc/package.nix

diff --git a/pkgs/by-name/re/re-intentbuilderc/package.nix b/pkgs/by-name/re/re-intentbuilderc/package.nix
new file mode 100644
index 000000000000..d6391c8f04ef
--- /dev/null
+++ b/pkgs/by-name/re/re-intentbuilderc/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromCodeberg,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "re-intentbuilderc";
+  version = "1.0.2";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "viraptor";
+    repo = "re-intentbuilderc";
+    tag = finalAttrs.version;
+    hash = "sha256-MucaZ+5MfwMj2nxMcKONxlVXaeHJnN1KVvP2961dQIY=";
+  };
+
+  cargoHash = "sha256-9PmIoXngNuWUXYa1f4CS5JS1yh+/9E8GBfjndIFEqTk=";
+
+  meta = {
+    mainProgram = "intentbuilderc";
+    description = "Open reimplementation of Apple's intentbuilderc";
+    homepage = "https://codeberg.com/viraptor/re-intentbuilderc";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ viraptor ];
+    platforms = lib.platforms.unix;
+  };
+})
