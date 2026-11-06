From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.pykaleidescape: 1.1.6 -> 1.2.0
Date: Fri, 06 Nov 2026 01:24:51 +0000
Message-ID: <583840.patch.bc8107e66f3b@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/bc8107e66f3ba186c60e14e4b39363ee7302e1a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SteveEasley/pykaleidescape/releases/tag/v1.2.0
---
 .../python-modules/pykaleidescape/default.nix            | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykaleidescape/default.nix b/pkgs/development/python-modules/pykaleidescape/default.nix
index ccfa1f0ae64f..f3eb2df5af91 100644
--- a/pkgs/development/python-modules/pykaleidescape/default.nix
+++ b/pkgs/development/python-modules/pykaleidescape/default.nix
@@ -12,16 +12,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pykaleidescape";
-  version = "1.1.6";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SteveEasley";
     repo = "pykaleidescape";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-irXm1kX9gy6XU1PWvFKG2IeUE7raKI2C0I6Vge1ZKsI=";
+    hash = "sha256-hVjxbmacnv3Ky0WYT2QGWMk/DPUiO151EE1l06GXiNU=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==84.0.0" "setuptools"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
