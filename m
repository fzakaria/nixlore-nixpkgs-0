From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tinyrecord: migrate to pyproject
Date: Fri, 31 Jul 2026 14:20:55 +0000
Message-ID: <547778.patch.2d7609ba26fd@nixpkgs.nixlore.dev>
In-Reply-To: <547778@nixpkgs.nixlore.dev>
References: <547778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547778/commits/2d7609ba26fd8cac9310d55a4ae2c88a559ab832
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinyrecord/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tinyrecord/default.nix b/pkgs/development/python-modules/tinyrecord/default.nix
index 8f4ccc1b1bc7..1d7bd3bd46cf 100644
--- a/pkgs/development/python-modules/tinyrecord/default.nix
+++ b/pkgs/development/python-modules/tinyrecord/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   tinydb,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "tinyrecord";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eugene-eeo";
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-mF4hpHuNyiQ5DurRnyLck5e/Vp26GCLkhD8eeSB4NYs=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pytestCheckHook
     tinydb
