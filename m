From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.websockify: migrate to pyproject
Date: Tue, 16 Jun 2026 12:12:55 +0000
Message-ID: <532305.patch.03daded7fc8a@nixpkgs.nixlore.dev>
In-Reply-To: <532305@nixpkgs.nixlore.dev>
References: <532305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532305/commits/03daded7fc8a08f6ad5c47e590da7caebb89a1c1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/websockify/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/websockify/default.nix b/pkgs/development/python-modules/websockify/default.nix
index 01aa8026ffb0..3d13556a178e 100644
--- a/pkgs/development/python-modules/websockify/default.nix
+++ b/pkgs/development/python-modules/websockify/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   jwcrypto,
   numpy,
   pytestCheckHook,
@@ -14,7 +15,7 @@
 buildPythonPackage rec {
   pname = "websockify";
   version = "0.13.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "novnc";
@@ -23,7 +24,9 @@ buildPythonPackage rec {
     hash = "sha256-b57L4o071zEt/gX9ZVzEpcnp0RCeo3peZrby2mccJgQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     jwcrypto
     numpy
     redis
