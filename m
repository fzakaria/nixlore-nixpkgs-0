From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.volvooncall: migrate to pyproject
Date: Mon, 15 Jun 2026 16:50:54 +0000
Message-ID: <532017.patch.f347c80e99d0@nixpkgs.nixlore.dev>
In-Reply-To: <532017@nixpkgs.nixlore.dev>
References: <532017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532017/commits/f347c80e99d0870f8c5225410f10ec1e849240ad
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/volvooncall/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index ac459dd7aaa1..eb87829a3382 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -7,6 +7,7 @@
   docopt,
   fetchFromGitHub,
   fetchpatch,
+  setuptools,
   geopy,
   mock,
   pytest-asyncio_0,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "volvooncall";
   version = "0.10.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "molobrakos";
@@ -34,7 +35,9 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ aiohttp ];
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
 
   optional-dependencies = {
     console = [
