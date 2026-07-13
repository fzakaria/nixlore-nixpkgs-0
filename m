From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] icingaweb2-thirdparty: migrate to by-name
Date: Mon, 13 Jul 2026 21:36:36 +0000
Message-ID: <541605.patch.9d2500d54056@nixpkgs.nixlore.dev>
In-Reply-To: <541605@nixpkgs.nixlore.dev>
References: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605/commits/9d2500d54056978ce28b46bffc8ec9e1844bd920
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ic/icingaweb2-thirdparty/package.nix      | 39 +++++++++++++++++++
 pkgs/servers/icingaweb2/thirdparty.nix        | 39 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 39 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
 delete mode 100644 pkgs/servers/icingaweb2/thirdparty.nix

diff --git a/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
new file mode 100644
index 000000000000..f598dad99a31
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "icingaweb2-thirdparty";
+  version = "0.13.1";
+
+  src = fetchFromGitHub {
+    owner = "Icinga";
+    repo = "icinga-php-thirdparty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vPr6rh/X5G///rqmgIdCYKDLeZMQVNK7FoINONO7Cw8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+  '';
+
+  passthru.tests = { inherit (nixosTests) icingaweb2; };
+
+  meta = {
+    description = "Third party dependencies for Icingaweb 2";
+    homepage = "https://github.com/Icinga/icinga-php-thirdparty";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      das_j
+      helsinki-Jo
+    ];
+  };
+})
diff --git a/pkgs/servers/icingaweb2/thirdparty.nix b/pkgs/servers/icingaweb2/thirdparty.nix
deleted file mode 100644
index f598dad99a31..000000000000
--- a/pkgs/servers/icingaweb2/thirdparty.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "icingaweb2-thirdparty";
-  version = "0.13.1";
-
-  src = fetchFromGitHub {
-    owner = "Icinga";
-    repo = "icinga-php-thirdparty";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-vPr6rh/X5G///rqmgIdCYKDLeZMQVNK7FoINONO7Cw8=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -r * "$out"
-  '';
-
-  passthru.tests = { inherit (nixosTests) icingaweb2; };
-
-  meta = {
-    description = "Third party dependencies for Icingaweb 2";
-    homepage = "https://github.com/Icinga/icinga-php-thirdparty";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26fbe99481f1..ff7d689b9e11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7384,7 +7384,6 @@ with pkgs;
 
   _surrealdbPackage = ../by-name/su/surrealdb/package.nix;
 
-  icingaweb2-thirdparty = callPackage ../servers/icingaweb2/thirdparty.nix { };
   icingaweb2 = callPackage ../servers/icingaweb2 { };
   icingaweb2Modules = recurseIntoAttrs {
     theme-april = callPackage ../servers/icingaweb2/theme-april { };
