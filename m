From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jianpu-ly: migrate to finalAttrs
Date: Wed, 03 Jun 2026 08:04:01 +0000
Message-ID: <527471.patch.f83f054ccc2b@nixpkgs.nixlore.dev>
In-Reply-To: <527471@nixpkgs.nixlore.dev>
References: <527471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527471/commits/f83f054ccc2bd45c7f4bf4358c5266dcad010882
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jianpu-ly/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/jianpu-ly/default.nix b/pkgs/development/python-modules/jianpu-ly/default.nix
index b04f9ea92985..22bdadfbec54 100644
--- a/pkgs/development/python-modules/jianpu-ly/default.nix
+++ b/pkgs/development/python-modules/jianpu-ly/default.nix
@@ -6,31 +6,31 @@
   lilypond,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jianpu-ly";
   version = "1.869";
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "jianpu_ly";
     hash = "sha256-xTownx9NOAzQtXsuhgzzqqt+GvT2IYIxwCvZfDnIPeg=";
   };
 
-  dependencies = [ lilypond ];
-
   build-system = [ setuptools ];
 
+  dependencies = [ lilypond ];
+
   pythonImportsCheck = [ "jianpu_ly" ];
 
   # no tests in shipped with upstream
   doCheck = false;
 
   meta = {
-    homepage = "https://ssb22.user.srcf.net/mwrhome/jianpu-ly.html";
     description = "Assists with printing jianpu";
-    changelog = "https://github.com/ssb22/jianpu-ly/releases/tag/v${version}";
+    homepage = "https://ssb22.user.srcf.net/mwrhome/jianpu-ly.html";
+    changelog = "https://github.com/ssb22/jianpu-ly/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ifurther ];
   };
-}
+})
