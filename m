From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/43] python3Packages.mockupdb: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:05 +0000
Message-ID: <481332.patch.8ee22e3aac48@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/8ee22e3aac48d38ff861771ca8642d617f8d01b5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mockupdb/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mockupdb/default.nix b/pkgs/development/python-modules/mockupdb/default.nix
index 1ef0a68ee826..2bed1610c14e 100644
--- a/pkgs/development/python-modules/mockupdb/default.nix
+++ b/pkgs/development/python-modules/mockupdb/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   pymongo,
   pythonAtLeast,
-  pythonOlder,
   pytestCheckHook,
 }:
 
@@ -14,7 +13,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   # use the removed ssl.wrap_socket function
-  disabled = pythonOlder "3.9" || pythonAtLeast "3.12";
+  disabled = pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
