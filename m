From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyspray: init at 1.0-rc11
Date: Thu, 04 Dec 2025 08:52:02 +0000
Message-ID: <467777.patch.67b548ba14b2@nixpkgs.nixlore.dev>
In-Reply-To: <467777@nixpkgs.nixlore.dev>
References: <467777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467777/commits/67b548ba14b21caf01d1e18c40b5213214622cbf
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyspray/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fl/flyspray/package.nix

diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
new file mode 100644
index 000000000000..73e0c07faa08
--- /dev/null
+++ b/pkgs/by-name/fl/flyspray/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchzip,
+  stdenv,
+  php,
+  phpCfg ? null,
+  withMariaDB ? false,
+  withPostgreSQL ? true,
+}:
+
+assert lib.assertMsg (
+  withPostgreSQL || withMariaDB
+) "At least one Flyspray database driver required";
+
+# The src tarball has the dependencies vendored. Considering that there is
+# no composer.lock, the easier option is using stdenv.mkDerivation over
+# php.buildComposerProject2 + building from source.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flyspray";
+  version = "1.0-rc11";
+
+  src = fetchzip {
+    url = "https://github.com/flyspray/flyspray/releases/download/v${finalAttrs.version}/flyspray-${finalAttrs.version}.tgz";
+    hash = "sha256-VNukYtHqf1OqWoyR+GXxgoX2GjTD4RfJ0SaGoDyHLJ4=";
+  };
+
+  php =
+    php.buildEnv {
+      # https://www.flyspray.org/docs/requirements/
+      extensions = (
+        { all, enabled }:
+        enabled
+        ++ [
+          all.gd
+          all.pdo
+          all.xml
+        ]
+        ++ lib.optionals withPostgreSQL [
+          all.pdo_pgsql
+          all.pgsql
+        ]
+        ++ lib.optionals withMariaDB [
+          all.mysqli
+          all.mysqlnd
+          all.pdo_mysql
+        ]
+      );
+    }
+    // lib.optionalAttrs (phpCfg != null) {
+      extraConfig = phpCfg;
+    };
+
+  postInstall = ''
+    DIR="$out/share/php/flyspray"
+    mkdir -p "$DIR"
+    cp -Tr "$src" "$DIR"
+  '';
+
+  meta = {
+    description = "Lightweight, web-based bug tracking system written in PHP for assisting with software development and project managements";
+    homepage = "https://www.flyspray.org";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+})
