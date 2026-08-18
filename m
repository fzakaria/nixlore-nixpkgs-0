From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.{cryptodatahub,cryptolyzer,cryptoparser}: add update script
Date: Tue, 18 Aug 2026 18:59:28 +0000
Message-ID: <554022.patch.cd62d4fe6051@nixpkgs.nixlore.dev>
In-Reply-To: <554022@nixpkgs.nixlore.dev>
References: <554022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554022/commits/cd62d4fe6051e2bf4b3e88f0977955e6df440fc1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 03388b1ed4acafc0f66cbac0644cff8ab6c8e903)
---
 pkgs/development/python-modules/cryptodatahub/default.nix | 2 ++
 pkgs/development/python-modules/cryptodatahub/update.sh   | 8 ++++++++
 pkgs/development/python-modules/cryptolyzer/default.nix   | 2 ++
 pkgs/development/python-modules/cryptoparser/default.nix  | 2 ++
 4 files changed, 14 insertions(+)
 create mode 100755 pkgs/development/python-modules/cryptodatahub/update.sh

diff --git a/pkgs/development/python-modules/cryptodatahub/default.nix b/pkgs/development/python-modules/cryptodatahub/default.nix
index cf0d617e0abd..cd1870d2a227 100644
--- a/pkgs/development/python-modules/cryptodatahub/default.nix
+++ b/pkgs/development/python-modules/cryptodatahub/default.nix
@@ -60,6 +60,8 @@ buildPythonPackage (finalAttrs: {
     "test/common/test_utils.py"
   ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Repository of cryptography-related data";
     homepage = "https://gitlab.com/coroner/cryptodatahub";
diff --git a/pkgs/development/python-modules/cryptodatahub/update.sh b/pkgs/development/python-modules/cryptodatahub/update.sh
new file mode 100755
index 000000000000..9575e6ababdb
--- /dev/null
+++ b/pkgs/development/python-modules/cryptodatahub/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+set -euox pipefail
+
+nix-update python3Packages.cryptodatahub
+nix-update python3Packages.cryptoparser
+nix-update python3Packages.cryptolyzer
diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index bde1bef552d2..1c8747463d0d 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -65,6 +65,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "cryptolyzer" ];
 
+  passthru.updateScript = ../cryptodatahub/update.sh;
+
   meta = {
     description = "Cryptographic protocol analyzer";
     homepage = "https://gitlab.com/coroner/cryptolyzer";
diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index 84f5dfbed117..7ff3acdccbfb 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -62,6 +62,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "cryptoparser" ];
 
+  passthru.updateScript = ../cryptodatahub/update.sh;
+
   meta = {
     description = "Security protocol parser and generator";
     homepage = "https://gitlab.com/coroner/cryptoparser";
