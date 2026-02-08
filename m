From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mini-httpd: rename from miniHttpd
Date: Sun, 08 Feb 2026 21:04:02 +0000
Message-ID: <488475.patch.f7dced43deb6@nixpkgs.nixlore.dev>
In-Reply-To: <488475@nixpkgs.nixlore.dev>
References: <488475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488475/commits/f7dced43deb65b35af64688d876fbdc77863d6ca
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 pkgs/by-name/mi/mini-httpd/package.nix | 31 ++++++++++++++++++++++++++
 pkgs/by-name/mi/miniHttpd/package.nix  | 31 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 32 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/mi/mini-httpd/package.nix
 delete mode 100644 pkgs/by-name/mi/miniHttpd/package.nix

diff --git a/pkgs/by-name/mi/mini-httpd/package.nix b/pkgs/by-name/mi/mini-httpd/package.nix
new file mode 100644
index 000000000000..7e11a2d32cba
--- /dev/null
+++ b/pkgs/by-name/mi/mini-httpd/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  boost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mini-httpd";
+  version = "1.7";
+
+  src = fetchurl {
+    url = "https://download-mirror.savannah.gnu.org/releases/mini-httpd/mini-httpd-${finalAttrs.version}.tar.gz";
+    sha256 = "0jggmlaywjfbdljzv5hyiz49plnxh0har2bnc9dq4xmj1pmjgs49";
+  };
+
+  buildInputs = [ boost ];
+
+  enableParallelBuilding = true;
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
+
+  meta = {
+    homepage = "http://mini-httpd.nongnu.org/";
+    description = "Minimalistic high-performance web server";
+    mainProgram = "httpd";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.peti ];
+  };
+})
diff --git a/pkgs/by-name/mi/miniHttpd/package.nix b/pkgs/by-name/mi/miniHttpd/package.nix
deleted file mode 100644
index 7e11a2d32cba..000000000000
--- a/pkgs/by-name/mi/miniHttpd/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  boost,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mini-httpd";
-  version = "1.7";
-
-  src = fetchurl {
-    url = "https://download-mirror.savannah.gnu.org/releases/mini-httpd/mini-httpd-${finalAttrs.version}.tar.gz";
-    sha256 = "0jggmlaywjfbdljzv5hyiz49plnxh0har2bnc9dq4xmj1pmjgs49";
-  };
-
-  buildInputs = [ boost ];
-
-  enableParallelBuilding = true;
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
-
-  meta = {
-    homepage = "http://mini-httpd.nongnu.org/";
-    description = "Minimalistic high-performance web server";
-    mainProgram = "httpd";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.peti ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..dd429058911a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1254,6 +1254,7 @@ mapAliases {
   minetest-touch = throw "'minetest-touch' has been renamed to/replaced by 'luanti-client'"; # Converted to throw 2025-10-27
   minetestclient = throw "'minetestclient' has been renamed to/replaced by 'luanti-client'"; # Converted to throw 2025-10-27
   minetestserver = throw "'minetestserver' has been renamed to/replaced by 'luanti-server'"; # Converted to throw 2025-10-27
+  miniHttpd = mini-httpd; # Added 2026-02-08
   minio_legacy_fs = throw "'minio_legacy_fs' has been removed, migrate your data and use 'minio'"; # Added 2026-02-02
   minizincide = warnAlias "'minizincide' has been renamed to 'minizinc-ide'" minizinc-ide; # Added 2026-01-03
   minizip2 = throw "'minizip2' has been renamed to/replaced by 'minizip-ng'"; # Converted to throw 2025-10-27
