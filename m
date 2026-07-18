From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ghrepo-stats: migrate to pyproject
Date: Sat, 18 Jul 2026 11:25:15 +0000
Message-ID: <543202.patch.9718bbddd9f8@nixpkgs.nixlore.dev>
In-Reply-To: <543202@nixpkgs.nixlore.dev>
References: <543202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543202/commits/9718bbddd9f80c9ca101fa2f2c924c74d54a60f3
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghrepo-stats/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ghrepo-stats/default.nix b/pkgs/development/python-modules/ghrepo-stats/default.nix
index ee83ba4a47d6..4b66dddd0d61 100644
--- a/pkgs/development/python-modules/ghrepo-stats/default.nix
+++ b/pkgs/development/python-modules/ghrepo-stats/default.nix
@@ -5,12 +5,13 @@
   fetchFromGitHub,
   matplotlib,
   pygithub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ghrepo-stats";
   version = "0.5.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mrbean-bremen";
@@ -34,6 +35,8 @@ buildPythonPackage rec {
   # Module has no tests
   doCheck = false;
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "ghrepo_stats" ];
 
   meta = {
