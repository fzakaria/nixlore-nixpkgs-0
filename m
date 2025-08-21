From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.{lix_2_93,git}.perl-bindings: init
Date: Thu, 21 Aug 2025 21:57:39 +0000
Message-ID: <435681.patch.a3a66a6ce232@nixpkgs.nixlore.dev>
In-Reply-To: <435681@nixpkgs.nixlore.dev>
References: <435681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435681/commits/a3a66a6ce232927412cdc02ddae7833e63ce8387
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used by Lix Hydra (and pretty much just Lix Hydra). Sorta useful to
getting rid of Lix's in-tree packaging of perl bindings.

Fixes: https://git.lix.systems/lix-project/lix/issues/976
---
 .../package-management/lix/common-lix.nix     |  3 +-
 .../lix/common-perl-bindings.nix              | 67 +++++++++++++++++++
 pkgs/tools/package-management/lix/default.nix |  4 ++
 3 files changed, 73 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/package-management/lix/common-perl-bindings.nix

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index ccd481c460e8..28c72bce053b 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -74,6 +74,7 @@ assert lib.assertMsg (
     version = "${version}${suffix}";
     cargoDeps = docCargoDeps;
   },
+  perl-bindings,
 
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   enableStatic ? stdenv.hostPlatform.isStatic,
@@ -371,7 +372,7 @@ stdenv.mkDerivation (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   passthru = {
-    inherit aws-sdk-cpp boehmgc;
+    inherit aws-sdk-cpp boehmgc perl-bindings;
     tests = {
       misc = nixosTests.nix-misc.default.passthru.override { nixPackage = finalAttrs.finalPackage; };
       installer = nixosTests.installer.simple.override { selectNixPackage = _: finalAttrs.finalPackage; };
diff --git a/pkgs/tools/package-management/lix/common-perl-bindings.nix b/pkgs/tools/package-management/lix/common-perl-bindings.nix
new file mode 100644
index 000000000000..1f8b189ad5da
--- /dev/null
+++ b/pkgs/tools/package-management/lix/common-perl-bindings.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  suffix ? "",
+  version,
+  src,
+  patches ? [ ],
+  ...
+}@args:
+
+{
+  stdenv,
+  lib,
+  lix,
+  boost,
+  capnproto,
+  perl,
+  libsodium,
+  meson,
+  pkg-config,
+  ninja,
+}:
+
+perl.pkgs.toPerlModule (
+  stdenv.mkDerivation {
+    pname = "lix-perl";
+    version = "${version}${suffix}";
+    inherit src patches;
+
+    # sourceRoot doesn't work due to us wanting to apply patches at the root
+    preConfigure = "cd perl";
+
+    nativeBuildInputs = [
+      pkg-config
+      meson
+      ninja
+    ];
+
+    buildInputs = [
+      lix
+      perl
+      boost
+      libsodium
+      perl.pkgs.DBI
+      perl.pkgs.DBDSQLite
+      # for kj-async
+      capnproto
+    ];
+
+    # point 'nix edit' and ofborg at the file that defines the attribute,
+    # not this common file.
+    pos = builtins.unsafeGetAttrPos "version" args;
+
+    enableParallelBuilding = true;
+
+    passthru = { inherit perl; };
+
+    meta = {
+      description = "Perl bindings for Lix";
+      homepage = "https://git.lix.systems/lix-project/lix/src/branch/main/perl";
+      license = lib.licenses.lgpl21Plus;
+      teams = [ lib.teams.lix ];
+      platforms = lib.platforms.unix;
+      # perl version checking is grumpy and we could patch it but we want to kill <2.93 anyway
+      broken = lib.versionOlder version "2.93";
+    };
+  }
+)
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index efc0ef628b0a..29501bf0dfe7 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -94,6 +94,10 @@ let
             stdenv = lixStdenv;
           };
 
+          perl-bindings = self.callPackage (callPackage ./common-perl-bindings.nix lix-args) {
+            stdenv = lixStdenv;
+          };
+
           nixpkgs-review = nixpkgs-review.override {
             nix = self.lix;
           };
