From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gehomesdk: modernize
Date: Mon, 08 Dec 2025 04:06:04 +0000
Message-ID: <468868.patch.f0b7ffb229b6@nixpkgs.nixlore.dev>
In-Reply-To: <468868@nixpkgs.nixlore.dev>
References: <468868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468868/commits/f0b7ffb229b6351173e061ef63e39da792c18c4a
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gehomesdk/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gehomesdk/default.nix b/pkgs/development/python-modules/gehomesdk/default.nix
index d212e1b2604a..bcfbf5e8dad5 100644
--- a/pkgs/development/python-modules/gehomesdk/default.nix
+++ b/pkgs/development/python-modules/gehomesdk/default.nix
@@ -8,7 +8,6 @@
   fetchPypi,
   humanize,
   pytestCheckHook,
-  pythonOlder,
   requests,
   setuptools,
   websockets,
@@ -19,8 +18,6 @@ buildPythonPackage rec {
   version = "2025.11.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-HS33yTE+3n0DKRD4+cr8zAE+xcW1ca7q8inQ7qwKJMA=";
@@ -47,7 +44,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python SDK for GE smart appliances";
     homepage = "https://github.com/simbaja/gehome";
-    changelog = "https://github.com/simbaja/gehome/blob/master/CHANGELOG.md";
+    changelog = "https://github.com/simbaja/gehome/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "gehome-appliance-data";
