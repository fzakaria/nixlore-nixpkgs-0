From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less-unstable: init at 712
Date: Wed, 15 Apr 2026 08:19:29 +0000
Message-ID: <510218.patch.1da9d90af9a9@nixpkgs.nixlore.dev>
In-Reply-To: <510218@nixpkgs.nixlore.dev>
References: <510218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510218/commits/1da9d90af9a9a46fb2237d9f4d73b33cc045a48b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/less-unstable/package.nix | 37 +++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/le/less-unstable/package.nix

diff --git a/pkgs/by-name/le/less-unstable/package.nix b/pkgs/by-name/le/less-unstable/package.nix
new file mode 100644
index 000000000000..4692108628bd
--- /dev/null
+++ b/pkgs/by-name/le/less-unstable/package.nix
@@ -0,0 +1,37 @@
+{
+  fetchurl,
+  less,
+  lib,
+  nix-update-script,
+}:
+
+less.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    pname = "${less.pname}-unstable";
+    version = "712";
+
+    src = fetchurl {
+      url = "https://www.greenwoodsoftware.com/less/less-${finalAttrs.version}-beta.tar.gz";
+      hash = "sha256-1RyH2xs8euZXax7UAFgbxzYdNnegCbnCQTM7JgUG8BE=";
+    };
+
+    __structuredAttrs = true;
+
+    passthru = prevAttrs.passthru or { } // {
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--url"
+          "https://github.com/gwsw/less"
+          "--version-regex"
+          "^v([0-9]+)$"
+        ];
+      };
+    };
+
+    meta = prevAttrs.meta // {
+      description = "More advanced file pager than 'more' (beta release)";
+      changelog = "https://github.com/gwsw/less/blob/v${finalAttrs.version}/NEWS";
+      maintainers = with lib.maintainers; [ yiyu ];
+    };
+  }
+)
