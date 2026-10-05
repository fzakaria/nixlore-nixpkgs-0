From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.korean-lunar-calendar: fix build
Date: Mon, 05 Oct 2026 01:53:29 +0000
Message-ID: <570347.patch.bb4a3d0e8e9d@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/bb4a3d0e8e9d9fe302b928464cce7b7e08c0ff3f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/korean-lunar-calendar/default.nix        | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/korean-lunar-calendar/default.nix b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
index a9f5d8d1a8a3..57a6b358af20 100644
--- a/pkgs/development/python-modules/korean-lunar-calendar/default.nix
+++ b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "korean-lunar-calendar";
   version = "0.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -15,12 +16,15 @@ buildPythonPackage rec {
     hash = "sha256-vlbye8BZT9u997vgD1BKn5KaMeMRvX2buTVhtkWvrec=";
   };
 
+  build-system = [ setuptools ];
+
   # no real tests
   pythonImportsCheck = [ "korean_lunar_calendar" ];
 
   meta = {
     description = "Library to convert Korean lunar-calendar to Gregorian calendar";
     homepage = "https://github.com/usingsky/korean_lunar_calendar_py";
+    changelog = "https://github.com/usingsky/korean_lunar_calendar_py/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ris ];
   };
