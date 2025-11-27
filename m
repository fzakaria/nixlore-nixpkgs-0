From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-pooldose: 0.7.8 -> 0.8.0
Date: Thu, 27 Nov 2025 07:39:56 +0000
Message-ID: <465523.patch.d9928f1d95c7@nixpkgs.nixlore.dev>
In-Reply-To: <465523@nixpkgs.nixlore.dev>
References: <465523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465523/commits/d9928f1d95c700f720753bde468d1998a6937b11
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmaertin/python-pooldose/compare/0.7.8...0.8.0

Changelog: https://github.com/lmaertin/python-pooldose/blob/0.8.0/CHANGELOG.md
---
 .../python-modules/python-pooldose/default.nix            | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-pooldose/default.nix b/pkgs/development/python-modules/python-pooldose/default.nix
index a91945b27487..e0cc2e089ea3 100644
--- a/pkgs/development/python-modules/python-pooldose/default.nix
+++ b/pkgs/development/python-modules/python-pooldose/default.nix
@@ -12,16 +12,20 @@
 
 buildPythonPackage rec {
   pname = "python-pooldose";
-  version = "0.7.8";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmaertin";
     repo = "python-pooldose";
     tag = version;
-    hash = "sha256-TOwogNRWmdbzEjvjSUYw9+5CXHfF2OXq8Jxaj3KsQ+A=";
+    hash = "sha256-zOl+c/bJmCH3ZUKcZDbRhnfctiQoq6z+C6LGHN6Jrhc=";
   };
 
+  postPatch = ''
+    rm -r src/pooldose/values/__pycache__
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
