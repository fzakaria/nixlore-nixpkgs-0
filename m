From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pycookiecheat: add optional dependencies
Date: Sat, 08 Nov 2025 10:38:25 +0000
Message-ID: <459709.patch.b4f5eca2dd07@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709/commits/b4f5eca2dd0734e5c719c2323d96a8e8d1bf756a
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycookiecheat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pycookiecheat/default.nix b/pkgs/development/python-modules/pycookiecheat/default.nix
index 4d89bd956541..39aa2021464e 100644
--- a/pkgs/development/python-modules/pycookiecheat/default.nix
+++ b/pkgs/development/python-modules/pycookiecheat/default.nix
@@ -5,6 +5,7 @@
   cryptography,
   fetchFromGitHub,
   keyring,
+  pygobject3,
   pytestCheckHook,
   pythonOlder,
   playwright,
@@ -41,6 +42,10 @@ buildPythonPackage rec {
     keyring
   ];
 
+  optional-dependencies = {
+    pygobject3 = [ pygobject3 ];
+  };
+
   nativeCheckInputs = [
     playwright
     pytestCheckHook
