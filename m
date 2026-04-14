From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-intentbuilderc: init at 1.0.1
Date: Tue, 14 Apr 2026 15:04:48 +0000
Message-ID: <509997.patch.31260c5652a9@nixpkgs.nixlore.dev>
In-Reply-To: <509997@nixpkgs.nixlore.dev>
References: <509997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509997/commits/31260c5652a98db3b4c801bb733b09cfdd72ba44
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
index 000000000000..5d3f2b5561a0
--- /dev/null
+++ b/pkgs/by-name/re/re-intentbuilderc/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromCodeberg,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "re-intentbuilderc";
+  version = "1.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "viraptor";
+    repo = "re-intentbuilderc";
+    tag = version;
+    hash = "sha256-OO150Arb07dyMRDTYkFZ1xgx33eN/O4hXSU2L9KX/rw=";
+  };
+
+  cargoHash = "sha256-c2dQoLfaJul00vbj6cWj+sQi/GLZef8JkpZuPFlqKzI=";
+
+  meta = {
+    mainProgram = "intentbuilderc";
+    description = "Open reimplementation of Apple's intentbuilderc";
+    homepage = "https://codeberg.com/viraptor/re-intentbuilderc";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ viraptor ];
+    platforms = lib.platforms.unix;
+  };
+}
