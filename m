From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eduvpn-common: 4.0.0 -> 5.0.3
Date: Wed, 30 Sep 2026 10:27:37 +0000
Message-ID: <568572.patch.0a64a69ff297@nixpkgs.nixlore.dev>
In-Reply-To: <568572@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572/commits/0a64a69ff2974a8ee40a5c423747eb693dce4951
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/eduVPN/eduvpn-common/releases/tag/5.0.3
---
 pkgs/by-name/li/libeduvpn-common/package.nix  | 22 +++++++++++++------
 .../python-modules/eduvpn-common/default.nix  | 13 ++++-------
 2 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
index c3620c01b38d..7446a029f15f 100644
--- a/pkgs/by-name/li/libeduvpn-common/package.nix
+++ b/pkgs/by-name/li/libeduvpn-common/package.nix
@@ -1,26 +1,34 @@
 {
   lib,
   buildGoModule,
-  fetchurl,
+  fetchFromCodeberg,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "libeduvpn-common";
-  version = "4.0.0";
+  version = "5.0.3";
 
-  src = fetchurl {
-    url = "https://codeberg.org/eduVPN/eduvpn-common/releases/download/${finalAttrs.version}/eduvpn-common-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pMxcHiX6Ct6QpU13JnoEyqt7bd58dmOxoncIp6PDvgo=";
+  src = fetchFromCodeberg {
+    owner = "eduVPN";
+    repo = "eduvpn-common";
+    tag = finalAttrs.version;
+    hash = "sha256-tJT0+ZCtiHOcWFBsIFuVocwGTDaj7fCK8B5eu+J1Y50=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-FoYK6f7AvkYf8PjI2JK0Jld/nFQ4Q5fulepqEhw3B4g=";
 
   buildPhase = ''
     runHook preBuild
-    go build -o libeduvpn-common-${finalAttrs.version}.so -buildmode=c-shared -tags=release ./exports
+    go build -o libeduvpn-common-${finalAttrs.version}.so -buildmode=c-shared ./exports
     runHook postBuild
   '';
 
+  checkPhase = ''
+    runHook preCheck
+    go test ./...
+    runHook postCheck
+  '';
+
   installPhase = ''
     runHook preInstall
     install -Dt $out/lib libeduvpn-common-${finalAttrs.version}.so
diff --git a/pkgs/development/python-modules/eduvpn-common/default.nix b/pkgs/development/python-modules/eduvpn-common/default.nix
index 17de202e067e..8423cb66ceec 100644
--- a/pkgs/development/python-modules/eduvpn-common/default.nix
+++ b/pkgs/development/python-modules/eduvpn-common/default.nix
@@ -1,15 +1,15 @@
 {
   buildPythonPackage,
   libeduvpn-common,
-  selenium,
   setuptools,
 }:
 
 buildPythonPackage rec {
   inherit (libeduvpn-common) version src;
   pname = "eduvpn-common";
+  pyproject = true;
 
-  sourceRoot = "${pname}-${version}/wrappers/python";
+  sourceRoot = "${src.name}/wrappers/python";
 
   patches = [ ./use-nix-lib.patch ];
 
@@ -18,14 +18,9 @@ buildPythonPackage rec {
                       --subst-var-by libeduvpn-common ${libeduvpn-common.out}/lib/lib${pname}-${version}.so
   '';
 
-  pyproject = true;
-
-  propagatedBuildInputs = [
-    libeduvpn-common
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  nativeCheckInputs = [ selenium ];
+  dependencies = [ libeduvpn-common ];
 
   pythonImportsCheck = [ "eduvpn_common" ];
 
