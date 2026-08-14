From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dirsearch: init at 0.5.0 (toPythonApplication of python3Packages.dirsearch)
Date: Fri, 14 Aug 2026 15:45:40 +0000
Message-ID: <552696.patch.370ec8abde11@nixpkgs.nixlore.dev>
In-Reply-To: <552696@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696/commits/370ec8abde117e04ed1107421e7b763b5657f39f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirsearch/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/di/dirsearch/package.nix

diff --git a/pkgs/by-name/di/dirsearch/package.nix b/pkgs/by-name/di/dirsearch/package.nix
new file mode 100644
index 000000000000..41d352f210bb
--- /dev/null
+++ b/pkgs/by-name/di/dirsearch/package.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  python3Packages,
+  # flags for optional dependencies
+  withRustBackend ? true,
+  withDbDeps ? true,
+}:
+
+python3Packages.toPythonApplication (
+  python3Packages.dirsearch.overridePythonAttrs (prevAttrs: {
+    dependencies =
+      prevAttrs.dependencies or [ ]
+      ++ lib.optionals withRustBackend prevAttrs.optional-dependencies.rustbackend
+      ++ lib.optionals withDbDeps prevAttrs.optional-dependencies.db;
+  })
+)
