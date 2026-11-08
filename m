From: "Geoffry Song" <goffrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oo7-kwallet-cli: init at 0.7.1 (inherited from oo7)
Date: Sun, 08 Nov 2026 23:30:43 +0000
Message-ID: <585177.patch.dcae4fa75a00@nixpkgs.nixlore.dev>
In-Reply-To: <585177@nixpkgs.nixlore.dev>
References: <585177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585177/commits/dcae4fa75a00b43cdc00c863d107ea395e699adb
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oo/oo7-kwallet-cli/package.nix | 25 +++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/oo/oo7-kwallet-cli/package.nix

diff --git a/pkgs/by-name/oo/oo7-kwallet-cli/package.nix b/pkgs/by-name/oo/oo7-kwallet-cli/package.nix
new file mode 100644
index 000000000000..76195b8290fb
--- /dev/null
+++ b/pkgs/by-name/oo/oo7-kwallet-cli/package.nix
@@ -0,0 +1,25 @@
+{
+  oo7,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oo7-kwallet-cli";
+  inherit (oo7) version src cargoDeps;
+
+  buildAndTestSubdir = "kwallet/cli";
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
+    description = "${oo7.meta.description} (kwallet-cli)";
+    mainProgram = "kwallet-cli";
+  };
+})
