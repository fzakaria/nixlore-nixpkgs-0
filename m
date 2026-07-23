From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] slurp-fediverse: init at 1.1.1
Date: Thu, 23 Jul 2026 18:10:03 +0000
Message-ID: <544946.patch.0d1647aeb653@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/0d1647aeb6532aa34ff9ee87d6eaba3384367c7b
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurp-fediverse/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sl/slurp-fediverse/package.nix

diff --git a/pkgs/by-name/sl/slurp-fediverse/package.nix b/pkgs/by-name/sl/slurp-fediverse/package.nix
new file mode 100644
index 000000000000..ad6a26981c32
--- /dev/null
+++ b/pkgs/by-name/sl/slurp-fediverse/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromCodeberg,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "slurp";
+  version = "1.1.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "vyr";
+    repo = "slurp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-bqIX+kG/VXLvw/ORqS+Gq8fezd0QW6dlKdLr2vW0YY0=";
+  };
+
+  vendorHash = "sha256-i/xoMJORuJbAQW+g9H95xQ5O3811NncCgJIL9OY+B5k=";
+
+  # Tests require networking
+  doCheck = false;
+
+  meta = {
+    description = "Tool for exporting data from and importing data to Fediverse instances";
+    homepage = "https://codeberg.org/vyr/slurp";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "slurp";
+  };
+})
