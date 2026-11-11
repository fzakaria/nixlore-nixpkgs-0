From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pydocket: 0.25.2 -> 0.28.0
Date: Wed, 11 Nov 2026 00:19:37 +0000
Message-ID: <586494.patch.51b7f2f3724b@nixpkgs.nixlore.dev>
In-Reply-To: <586494@nixpkgs.nixlore.dev>
References: <586494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586494/commits/51b7f2f3724b000015ffc616ac959d6455535b1e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydocket/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
index cb9dfbbd75b9..eb0ce2e1a409 100644
--- a/pkgs/development/python-modules/pydocket/default.nix
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -25,16 +25,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydocket";
-  version = "0.25.2";
+  version = "0.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "docket";
-    tag = finalAttrs.version;
-    hash = "sha256-xiA4VHRDPv3iMil/MjFezAQCqw6rsR1nHj9fdBzHEQk=";
+    tag = "python/v${finalAttrs.version}";
+    hash = "sha256-X9lOHTw5lvcklMgR0wRUcYJCI9qVhy2Bs2FXsCI8g84=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  pythonRelaxDeps = [ "opentelemetry-api" ];
+
   build-system = [
     hatch-vcs
     hatchling
