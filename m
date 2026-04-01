From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kicad: add version 9.0.8
Date: Wed, 01 Apr 2026 23:35:41 +0000
Message-ID: <505852.patch.c12d12ef0363@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852/commits/c12d12ef03639cb2e02cf1a5b43e3b27b5ba4704
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/custom_versions.nix | 24 +++++++++++++++++++++++
 pkgs/by-name/ki/kicad/package.nix         | 10 ++++++++--
 pkgs/top-level/all-packages.nix           |  5 +++++
 pkgs/top-level/python-packages.nix        |  2 ++
 4 files changed, 39 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ki/kicad/custom_versions.nix

diff --git a/pkgs/by-name/ki/kicad/custom_versions.nix b/pkgs/by-name/ki/kicad/custom_versions.nix
new file mode 100644
index 000000000000..fcb46582547e
--- /dev/null
+++ b/pkgs/by-name/ki/kicad/custom_versions.nix
@@ -0,0 +1,24 @@
+{
+  "kicad9" = {
+    kicadVersion = {
+      version = "9.0.8";
+      src = {
+        rev = "1b361e77008b6a38253c4d90d7c749f4aef0f07f";
+        sha256 = "1b995p0qb9cjpj0n3x3szbqr6d7fxwmrp2nbx37y7ym2bc1lpxd8";
+      };
+    };
+    libVersion = {
+      version = "9.0.8";
+      libSources = {
+        symbols.rev = "83b87ce54ef7c17da4cefe45ad99a5f8d375abe6";
+        symbols.sha256 = "08qb4rqxsyhrcvj1k200m2c06jjy7jwjmf9n1qkcm0biqqc5dba4";
+        templates.rev = "319c71222af4205673e0cab9d772a02bbb34c597";
+        templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
+        footprints.rev = "384ecd066fcaef6aacdd099ca0bb7c47499a9a4b";
+        footprints.sha256 = "1w7dkb93s84ymi1syxpzacbmkxlnlh0k4z1c62nabspb901nn524";
+        packages3d.rev = "6b3a47da075011b33b6de17aa499690f8c5be4a7";
+        packages3d.sha256 = "1j26dmgz7xfixlqrzclb1wpc6zkd10n1fq7rmdrgwwx083p3c7a8";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 17375461d17d..1ca3958d6017 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -22,6 +22,7 @@
   jq,
 
   pname ? "kicad",
+  version9 ? false,
   stable ? true,
   compressStep ? true,
   testing ? false,
@@ -84,13 +85,15 @@
 
 let
   baseName =
-    if testing then
+    if version9 then
+      "kicad9"
+    else if testing then
       "kicad-testing"
     else if stable then
       "kicad"
     else
       "kicad-unstable";
-  versionsImport = import ./versions.nix;
+  versionsImport = import ./versions.nix // import ./custom_versions.nix;
 
   # versions.nix does not provide us with version, src and rev. We
   # need to turn this into appropriate fetcher calls.
@@ -315,6 +318,9 @@ stdenv.mkDerivation rec {
     supportedFeatures = [ "commit" ];
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description =
       (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7253d25f4f8..948fc92eedb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11774,6 +11774,11 @@ with pkgs;
     pname = "kicad-small";
     with3d = false;
   };
+
+  kicad9 = kicad.override {
+    pname = "kicad9";
+    version9 = true;
+  };
   # this is the stable branch at whatever point update.sh last updated versions.nix
   kicad-testing = kicad.override {
     pname = "kicad-testing";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91208e3b4e53..2909d408f6d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8293,6 +8293,8 @@ self: super: with self; {
 
   kicad-python = callPackage ../development/python-modules/kicad-python { };
 
+  kicad9 = toPythonModule (pkgs.kicad9.override { python3 = python; }).src;
+
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
   kinparse = callPackage ../development/python-modules/kinparse { };
