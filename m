From: "Matteo Bonesoli" <snifex@phnxdev.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hareTools.hare-update: init at 0.26.0.0
Date: Mon, 29 Jun 2026 01:47:35 +0000
Message-ID: <536505.patch.0cf84c9c2d17@nixpkgs.nixlore.dev>
In-Reply-To: <536505@nixpkgs.nixlore.dev>
References: <536505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536505/commits/0cf84c9c2d17b8e1d1a5db854e10f5c2e8c0daf9
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 .../tools/hare-tools/hare-tools-hook.nix      |  2 +-
 .../tools/hare-tools/hare-tools-hook.sh       |  2 +-
 .../tools/hare-tools/hare-update/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/hare-tools.nix                 | 11 ++++++
 5 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/hare-tools/hare-update/default.nix
 create mode 100644 pkgs/top-level/hare-tools.nix

diff --git a/pkgs/development/tools/hare-tools/hare-tools-hook.nix b/pkgs/development/tools/hare-tools/hare-tools-hook.nix
index f1a5fd740868..fc1f8c202b7a 100644
--- a/pkgs/development/tools/hare-tools/hare-tools-hook.nix
+++ b/pkgs/development/tools/hare-tools/hare-tools-hook.nix
@@ -7,9 +7,9 @@
 makeSetupHook {
   name = "hare-tools-hook";
   propagatedBuildInputs = [ hareHook ];
-  maintainers = with lib.maintainers; [ snifexx ];
   meta = {
     description = "Setup hook for the Hare tools";
+    maintainers = with lib.maintainers; [ snifexx ];
     inherit (hareHook.meta) badPlatforms platforms;
   };
 } ./hare-tools-hook.sh
diff --git a/pkgs/development/tools/hare-tools/hare-tools-hook.sh b/pkgs/development/tools/hare-tools/hare-tools-hook.sh
index 0f79fd32b2a7..f911c1e7c6fe 100644
--- a/pkgs/development/tools/hare-tools/hare-tools-hook.sh
+++ b/pkgs/development/tools/hare-tools/hare-tools-hook.sh
@@ -1,5 +1,5 @@
 addHareToolpath() {
-  readonly toolpath="${1-}/libexec/hare"
+  local -r toolpath="${1-}/libexec/hare"
   if [[ -d "$toolpath" ]]; then
     addToSearchPath HARE_TOOLPATH "$toolpath"
   fi
diff --git a/pkgs/development/tools/hare-tools/hare-update/default.nix b/pkgs/development/tools/hare-tools/hare-update/default.nix
new file mode 100644
index 000000000000..ad26a9888016
--- /dev/null
+++ b/pkgs/development/tools/hare-tools/hare-update/default.nix
@@ -0,0 +1,37 @@
+{
+  fetchFromSourcehut,
+  hareToolsHook,
+  lib,
+  stdenv
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-update";
+  version = "0.26.0.0";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hare-update";
+    tag = finalAttrs.version;
+    hash = "sha256-E6N9UMYdNTgy0tppBgOwT14WUXvjliSh/ps16fPDFN8=";
+  };
+
+  nativeBuildInputs = [
+    hareToolsHook
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Tool for assisting in updating Hare codebases affected by breaking changes";
+    longDescription = ''
+      hare-update is a Hare add-on which assists in migrating a Hare codebases
+      to a newer release of Hare by scanning your code, identifying areas
+      impacted by breaking changes, and suggesting the appropriate fix.
+    '';
+    homepage = "https://git.sr.ht/~sircmpwn/hare-update";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ snifexx ];
+    inherit (hareToolsHook.meta) platforms badPlatforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cc7f7fcadba..ee4dd06d33a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2350,6 +2350,8 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
+  hareTools = recurseIntoAttrs (callPackage ./hare-tools.nix { });
+
   hdf5 = callPackage ../tools/misc/hdf5 {
     fortranSupport = false;
     fortran = gfortran;
diff --git a/pkgs/top-level/hare-tools.nix b/pkgs/top-level/hare-tools.nix
new file mode 100644
index 000000000000..ee88ccd95c40
--- /dev/null
+++ b/pkgs/top-level/hare-tools.nix
@@ -0,0 +1,11 @@
+{ lib, newScope }:
+
+lib.makeScope newScope (
+  self:
+  let
+    inherit (self) callPackage;
+  in
+  {
+    hare-update = callPackage ../development/tools/hare-tools/hare-update { };
+  }
+)
