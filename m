From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aio-georss-client: modernize
Date: Sat, 15 Nov 2025 09:22:50 +0000
Message-ID: <461859.patch.6f61fa27ae23@nixpkgs.nixlore.dev>
In-Reply-To: <461859@nixpkgs.nixlore.dev>
References: <461859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461859/commits/6f61fa27ae23f7ed3ceb23790e4792bd9ad0a441
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aio-georss-client/default.nix           | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aio-georss-client/default.nix b/pkgs/development/python-modules/aio-georss-client/default.nix
index 2dc971567df3..30d85816773f 100644
--- a/pkgs/development/python-modules/aio-georss-client/default.nix
+++ b/pkgs/development/python-modules/aio-georss-client/default.nix
@@ -9,7 +9,6 @@
   mock,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   requests,
   setuptools,
   xmltodict,
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "0.14";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "exxamalte";
     repo = "python-aio-georss-client";
@@ -53,8 +50,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for accessing GeoRSS feeds";
     homepage = "https://github.com/exxamalte/python-aio-georss-client";
-    changelog = "https://github.com/exxamalte/python-aio-georss-client/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 ];
+    changelog = "https://github.com/exxamalte/python-aio-georss-client/blob/${src.tag}/CHANGELOG.md";
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
 }
