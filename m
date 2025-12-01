From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytapo: modernize
Date: Mon, 01 Dec 2025 18:43:41 +0000
Message-ID: <466907.patch.7f5fd427933c@nixpkgs.nixlore.dev>
In-Reply-To: <466907@nixpkgs.nixlore.dev>
References: <466907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466907/commits/7f5fd427933c7d8f671fdf7e7dc767e59fd194e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytapo/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytapo/default.nix b/pkgs/development/python-modules/pytapo/default.nix
index 17badc29258d..211e36c3578d 100644
--- a/pkgs/development/python-modules/pytapo/default.nix
+++ b/pkgs/development/python-modules/pytapo/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   pycryptodome,
   python-kasa,
-  pythonOlder,
   requests,
   rtp,
   setuptools,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "3.3.54";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-B31PTYqXFzLkn/YuFbq0G7SDA1wMqAcwGOaj3xfmxYA=";
@@ -41,7 +38,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for communication with Tapo Cameras";
     homepage = "https://github.com/JurajNyiri/pytapo";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/JurajNyiri/pytapo/releases/tag/${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fleaz ];
   };
 }
