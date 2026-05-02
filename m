From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.weconnect: relax requests
Date: Sat, 02 May 2026 09:31:10 +0000
Message-ID: <515801.patch.26b4198f611d@nixpkgs.nixlore.dev>
In-Reply-To: <515801@nixpkgs.nixlore.dev>
References: <515801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515801/commits/26b4198f611d4d878169b59af865ed9528314ea3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weconnect/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weconnect/default.nix b/pkgs/development/python-modules/weconnect/default.nix
index 0573db759011..f11a3c57afb2 100644
--- a/pkgs/development/python-modules/weconnect/default.nix
+++ b/pkgs/development/python-modules/weconnect/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage rec {
       --replace-fail "required_plugins = pytest-cov" ""
   '';
 
+  pythonRelaxDeps = [
+    "oauthlib"
+    "requests"
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -42,8 +47,6 @@ buildPythonPackage rec {
     requests
   ];
 
-  pythonRelaxDeps = [ "oauthlib" ];
-
   optional-dependencies = {
     Images = [
       ascii-magic
