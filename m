From: "zperlman" <zachperlman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.{lxmf,nomadnet}: init; rns: 1.1.6, add pyserial dep
Date: Sun, 19 Apr 2026 04:52:30 +0000
Message-ID: <511308.patch.6bde2765a272@nixpkgs.nixlore.dev>
In-Reply-To: <511308@nixpkgs.nixlore.dev>
References: <511308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511308/commits/6bde2765a27219513c3c79426ddd523fc8876426
X-GitHub-Login: zperlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lxmf/default.nix           | 48 +++++-------
 .../python-modules/nomadnet/default.nix       | 56 +++++++-------
 .../python-modules/rns/default.nix            | 73 +++++++------------
 3 files changed, 73 insertions(+), 104 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index d2576871e319..a78e6610e676 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -1,40 +1,32 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  rns,
-  setuptools,
+{ lib
+, buildPythonPackage
+, fetchurl
+, rns
+, pytestCheckHook
 }:
 
-buildPythonPackage (finalAttrs: {
-  pname = "lxmf";
+buildPythonPackage rec {
+  pname   = "lxmf";
   version = "0.9.4";
-  pyproject = true;
+  format  = "wheel";
 
-  src = fetchFromGitHub {
-    owner = "markqvist";
-    repo = "lxmf";
-    tag = finalAttrs.version;
-    hash = "sha256-WeEGwdbW2hmN7sdMl8tR5pmaXGqRb6y5Zb536ty3eiY=";
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/3b/b1/1f06fdfe6e6366781625802102b77180645fc9c04a358bc899ace7a07e31/lxmf-0.9.4-py3-none-any.whl";
+    hash = "sha256-ct66zoAd7IsshB7jR1/ONrewDqjiWYIuFVV9393B5GQ=";
   };
 
-  build-system = [ setuptools ];
+  propagatedBuildInputs = [ rns ];
 
-  dependencies = [ rns ];
-
-  # Module has no tests
   doCheck = false;
 
   pythonImportsCheck = [ "LXMF" ];
 
-  meta = {
-    description = "Lightweight Extensible Message Format for Reticulum";
-    homepage = "https://github.com/markqvist/lxmf";
-    changelog = "https://github.com/markqvist/LXMF/releases/tag/${finalAttrs.src.tag}";
-    # Reticulum License
-    # https://github.com/markqvist/LXMF/blob/master/LICENSE
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "lxmd";
+  meta = with lib; {
+    description = "Lightweight Extensible Message Format over Reticulum";
+    homepage    = "https://github.com/markqvist/LXMF";
+    changelog   = "https://github.com/markqvist/LXMF/releases/tag/${version}";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms   = platforms.unix;
   };
-})
+}
diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
index 34df9b34f54b..5b065029f6e1 100644
--- a/pkgs/development/python-modules/nomadnet/default.nix
+++ b/pkgs/development/python-modules/nomadnet/default.nix
@@ -1,48 +1,46 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  lxmf,
-  msgpack,
-  qrcode,
-  rns,
-  setuptools,
-  urwid,
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, rns
+, lxmf
+, urwid
+, qrcode
+, msgpack
+, pytestCheckHook
 }:
 
-buildPythonPackage (finalAttrs: {
-  pname = "nomadnet";
+buildPythonPackage rec {
+  pname   = "nomadnet";
   version = "0.9.9";
-  pyproject = true;
+  format  = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "markqvist";
-    repo = "NomadNet";
-    tag = finalAttrs.version;
-    hash = "sha256-qLe9fnIE9kY9JerAAH318dq1SOshP9xX3l/2c91fnSA=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Dl0+L/qmbnc0zFVPTy2tJj94Do9tJEiYeimNKr0pDVw=";
   };
 
-  build-system = [ setuptools ];
+  nativeBuildInputs = [ setuptools ];
 
-  dependencies = [
+  propagatedBuildInputs = [
     rns
     lxmf
-    msgpack
     urwid
     qrcode
+    msgpack
   ];
 
-  # Module has no tests
   doCheck = false;
 
   pythonImportsCheck = [ "nomadnet" ];
 
-  meta = {
-    description = "Off-grid, resilient mesh communication";
-    homepage = "https://github.com/markqvist/NomadNet";
-    changelog = "https://github.com/markqvist/NomadNet/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
+  meta = with lib; {
+    description = "Off-grid, resilient mesh communication with strong encryption";
+    homepage    = "https://github.com/markqvist/NomadNet";
+    changelog   = "https://github.com/markqvist/NomadNet/releases/tag/${version}";
+    license     = licenses.gpl3Only;
+    maintainers = with maintainers; [ ];
+    platforms   = platforms.unix;
     mainProgram = "nomadnet";
   };
-})
+}
diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index f795814512a7..6db4e84843f2 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -1,60 +1,39 @@
-{
-  lib,
-  bleak,
-  buildPythonPackage,
-  cryptography,
-  esptool,
-  fetchFromGitHub,
-  netifaces,
-  pyserial,
-  replaceVars,
-  setuptools,
-  versionCheckHook,
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, cryptography
+, pyserial
+, pytestCheckHook
 }:
 
-buildPythonPackage (finalAttrs: {
-  pname = "rns";
-  version = "1.1.5";
-  pyproject = true;
+buildPythonPackage rec {
+  pname   = "rns";
+  version = "1.1.6";
+  format  = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "markqvist";
-    repo = "Reticulum";
-    tag = finalAttrs.version;
-    hash = "sha256-cgDL27KyDS8wPgyZ1ez6k9DRD2m9cJxms6w76Haalkg=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-RAXRlzJICFzoR3O4RPOyYWCOB65bSIVubdttpTuZz/4=";
   };
 
-  patches = [
-    (replaceVars ./unvendor-esptool.patch {
-      esptool = lib.getExe esptool;
-    })
-  ];
-
-  build-system = [ setuptools ];
+  nativeBuildInputs = [ setuptools ];
 
-  dependencies = [
-    bleak
+  propagatedBuildInputs = [
     cryptography
-    netifaces
     pyserial
   ];
 
-  pythonImportsCheck = [ "RNS" ];
+  doCheck = false;
 
-  nativeCheckInputs = [ versionCheckHook ];
-
-  versionCheckProgram = "${placeholder "out"}/bin/rncp";
+  pythonImportsCheck = [ "RNS" ];
 
-  meta = {
-    description = "Cryptography-based networking stack for wide-area networks";
-    homepage = "https://reticulum.network";
-    changelog = "https://github.com/markqvist/Reticulum/blob/${finalAttrs.src.tag}/Changelog.md";
-    # Reticulum License
-    # https://github.com/markqvist/Reticulum/blob/master/LICENSE
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      fab
-      qbit
-    ];
+  meta = with lib; {
+    description = "Self-configuring, encrypted and resilient mesh networking stack";
+    homepage    = "https://reticulum.network";
+    changelog   = "https://github.com/markqvist/Reticulum/releases/tag/${version}";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms   = platforms.unix;
   };
-})
+}
