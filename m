From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] icingaweb2-ipl: migrate to by-name
Date: Mon, 13 Jul 2026 21:36:34 +0000
Message-ID: <541605.patch.cd94cb75936e@nixpkgs.nixlore.dev>
In-Reply-To: <541605@nixpkgs.nixlore.dev>
References: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605/commits/cd94cb75936ed43486c9f5be3e7327bcda1d55e1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2-ipl/package.nix | 39 ++++++++++++++++++++++
 pkgs/servers/icingaweb2/ipl.nix            | 39 ----------------------
 pkgs/top-level/all-packages.nix            |  1 -
 3 files changed, 39 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ic/icingaweb2-ipl/package.nix
 delete mode 100644 pkgs/servers/icingaweb2/ipl.nix

diff --git a/pkgs/by-name/ic/icingaweb2-ipl/package.nix b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
new file mode 100644
index 000000000000..66d86299d3c2
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "icingaweb2-ipl";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "Icinga";
+    repo = "icinga-php-library";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rtaXcJGguVZrdH7y3Ex/hgb+5oC+rrkrhllYHMQr9ns=";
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
+    description = "PHP library package for Icingaweb 2";
+    homepage = "https://github.com/Icinga/icinga-php-library";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      das_j
+      helsinki-Jo
+    ];
+  };
+})
diff --git a/pkgs/servers/icingaweb2/ipl.nix b/pkgs/servers/icingaweb2/ipl.nix
deleted file mode 100644
index 66d86299d3c2..000000000000
--- a/pkgs/servers/icingaweb2/ipl.nix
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
-  pname = "icingaweb2-ipl";
-  version = "0.17.0";
-
-  src = fetchFromGitHub {
-    owner = "Icinga";
-    repo = "icinga-php-library";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-rtaXcJGguVZrdH7y3Ex/hgb+5oC+rrkrhllYHMQr9ns=";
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
-    description = "PHP library package for Icingaweb 2";
-    homepage = "https://github.com/Icinga/icinga-php-library";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff6eb81a671b..26fbe99481f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7384,7 +7384,6 @@ with pkgs;
 
   _surrealdbPackage = ../by-name/su/surrealdb/package.nix;
 
-  icingaweb2-ipl = callPackage ../servers/icingaweb2/ipl.nix { };
   icingaweb2-thirdparty = callPackage ../servers/icingaweb2/thirdparty.nix { };
   icingaweb2 = callPackage ../servers/icingaweb2 { };
   icingaweb2Modules = recurseIntoAttrs {
