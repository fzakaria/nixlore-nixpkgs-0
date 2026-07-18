From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ghrepo-stats: migrate to finalAttrs
Date: Sat, 18 Jul 2026 11:25:17 +0000
Message-ID: <543202.patch.4b4448482a3c@nixpkgs.nixlore.dev>
In-Reply-To: <543202@nixpkgs.nixlore.dev>
References: <543202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543202/commits/4b4448482a3cdc82e05ca94da71966d004fe43b1
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ghrepo-stats/default.nix      | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ghrepo-stats/default.nix b/pkgs/development/python-modules/ghrepo-stats/default.nix
index 29ed998584e0..66600c873038 100644
--- a/pkgs/development/python-modules/ghrepo-stats/default.nix
+++ b/pkgs/development/python-modules/ghrepo-stats/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ghrepo-stats";
   version = "0.5.5";
   pyproject = true;
@@ -16,11 +16,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mrbean-bremen";
     repo = "ghrepo-stats";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zdBIX/uetkOAalg4uJPWXRL9WUgNN+hmqUwQDTdzrzA=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     beautifulsoup4
     matplotlib
     pygithub
@@ -29,16 +31,14 @@ buildPythonPackage rec {
   # Module has no tests
   doCheck = false;
 
-  build-system = [ setuptools ];
-
   pythonImportsCheck = [ "ghrepo_stats" ];
 
   meta = {
     description = "Python module and CLI tool for GitHub repo statistics";
-    mainProgram = "show-ghstats";
     homepage = "https://github.com/mrbean-bremen/ghrepo-stats";
-    changelog = "https://github.com/mrbean-bremen/ghrepo-stats/blob/v${version}/CHANGES.md";
+    changelog = "https://github.com/mrbean-bremen/ghrepo-stats/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "show-ghstats";
   };
-}
+})
