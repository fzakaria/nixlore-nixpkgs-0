From: "Geoffry Song" <goffrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] oo7-cargo-credential: init at 0.7.1 (inherited from oo7)
Date: Sun, 08 Nov 2026 23:30:41 +0000
Message-ID: <585177.patch.821b863293d5@nixpkgs.nixlore.dev>
In-Reply-To: <585177@nixpkgs.nixlore.dev>
References: <585177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585177/commits/821b863293d5dcaa39c98c99a7091773e5bb3355
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oo/oo7-cargo-credential/package.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/oo/oo7-cargo-credential/package.nix

diff --git a/pkgs/by-name/oo/oo7-cargo-credential/package.nix b/pkgs/by-name/oo/oo7-cargo-credential/package.nix
new file mode 100644
index 000000000000..014cfcebaa02
--- /dev/null
+++ b/pkgs/by-name/oo/oo7-cargo-credential/package.nix
@@ -0,0 +1,25 @@
+{
+  oo7,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oo7-cargo-credential";
+  inherit (oo7) version src cargoDeps;
+
+  buildAndTestSubdir = "cargo-credential";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (oo7.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+    description = "${oo7.meta.description} (cargo-credential helper)";
+    mainProgram = "cargo-credential-oo7";
+  };
+})
