From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.sockjs: modernize
Date: Sat, 15 Nov 2025 10:26:46 +0000
Message-ID: <461868.patch.a353c599d13b@nixpkgs.nixlore.dev>
In-Reply-To: <461868@nixpkgs.nixlore.dev>
References: <461868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461868/commits/a353c599d13b72f93349938736595542bcb33c21
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sockjs/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sockjs/default.nix b/pkgs/development/python-modules/sockjs/default.nix
index c41bef8e1c7f..ceadfea7d037 100644
--- a/pkgs/development/python-modules/sockjs/default.nix
+++ b/pkgs/development/python-modules/sockjs/default.nix
@@ -3,25 +3,29 @@
   buildPythonPackage,
   fetchPypi,
   aiohttp,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "sockjs";
   version = "0.13.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-V+lZoj8gqNVRSdHl2ws7hwcm8rStgWbUG9z0EbNs33Y=";
   };
 
-  propagatedBuildInputs = [ aiohttp ];
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
 
   pythonImportsCheck = [ "sockjs" ];
 
   meta = with lib; {
     description = "Sockjs server";
     homepage = "https://github.com/aio-libs/sockjs";
+    changelog = "https://github.com/aio-libs/sockjs/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ freezeboy ];
   };
