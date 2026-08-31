From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pandera: init cli at 0.33.0
Date: Mon, 31 Aug 2026 02:43:33 +0000
Message-ID: <558221.patch.4a00e18f4a10@nixpkgs.nixlore.dev>
In-Reply-To: <558221@nixpkgs.nixlore.dev>
References: <558221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558221/commits/4a00e18f4a10ed2ed4ff58e2d8bcdf333725aca7
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandera/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/pa/pandera/package.nix

diff --git a/pkgs/by-name/pa/pandera/package.nix b/pkgs/by-name/pa/pandera/package.nix
new file mode 100644
index 000000000000..1ae3102f99a9
--- /dev/null
+++ b/pkgs/by-name/pa/pandera/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication (
+  python3Packages.pandera.overridePythonAttrs (oldAttrs: {
+    # The CLI's three subcommands each lazily import a different extra:
+    # validate/infer need a dataframe backend and the serialization formats,
+    # generate needs hypothesis.
+    dependencies =
+      oldAttrs.dependencies
+      ++ lib.concatMap (extra: oldAttrs.optional-dependencies.${extra}) [
+        "cli"
+        "io"
+        "narwhals"
+        "pandas"
+        "polars"
+        "pyarrow"
+        "strategies"
+      ];
+  })
+)
