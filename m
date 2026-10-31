From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shopify-spy: init at 0.4.1
Date: Sat, 31 Oct 2026 22:16:38 +0000
Message-ID: <581562.patch.405d99316f1c@nixpkgs.nixlore.dev>
In-Reply-To: <581562@nixpkgs.nixlore.dev>
References: <581562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581562/commits/405d99316f1c1fc49a76c561c629c86b38d932e7
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sh/shopify-spy/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/sh/shopify-spy/package.nix

diff --git a/pkgs/by-name/sh/shopify-spy/package.nix b/pkgs/by-name/sh/shopify-spy/package.nix
new file mode 100644
index 000000000000..b969deb0903f
--- /dev/null
+++ b/pkgs/by-name/sh/shopify-spy/package.nix
@@ -0,0 +1,8 @@
+{ python3Packages }:
+
+# The CLI includes the excel extra, so --format xlsx works
+python3Packages.toPythonApplication (
+  python3Packages.shopify-spy.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ old.optional-dependencies.excel;
+  })
+)
