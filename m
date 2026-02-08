From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.qreactor: update to qt6, enable strictDeps to prevent leaks
Date: Sun, 08 Feb 2026 21:46:14 +0000
Message-ID: <488500.patch.2a2cba531d3e@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/2a2cba531d3e6ebc3faaad80ab9e1918cfe4b812
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qreactor/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
index 42d50befe550..3368929fe9e6 100644
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ b/pkgs/development/python-modules/qreactor/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   twisted,
   qtpy,
-  pyqt5,
+  pyqt6,
 }:
 
 buildPythonPackage {
@@ -19,12 +19,14 @@ buildPythonPackage {
     sha256 = "1nb5iwg0nfz86shw28a2kj5pyhd4jvvxhf73fhnfbl8scgnvjv9h";
   };
 
+  strictDeps = true;
+
   propagatedBuildInputs = [
     twisted
     qtpy
   ];
 
-  nativeCheckInputs = [ pyqt5 ];
+  nativeCheckInputs = [ pyqt6 ];
 
   pythonImportsCheck = [ "qreactor" ];
 
