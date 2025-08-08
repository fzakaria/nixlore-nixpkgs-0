From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wsgitools: fix pythonAtLeast condition
Date: Fri, 08 Aug 2025 13:35:00 +0000
Message-ID: <432011.patch.31a1185da9aa@nixpkgs.nixlore.dev>
In-Reply-To: <432011@nixpkgs.nixlore.dev>
References: <432011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432011/commits/31a1185da9aad5e63bf5d5cd72485201a398bb17
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asyncore was removed with the 3.13 release of python.

3.12 still had it, hence we can patch "one version later"
---
 pkgs/development/python-modules/wsgitools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wsgitools/default.nix b/pkgs/development/python-modules/wsgitools/default.nix
index 83b33529214d..0cddfd943d17 100644
--- a/pkgs/development/python-modules/wsgitools/default.nix
+++ b/pkgs/development/python-modules/wsgitools/default.nix
@@ -20,8 +20,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  # the built-in asyncore library was removed in python 3.12
-  dependencies = lib.optionals (pythonAtLeast "3.12") [ pyasyncore ];
+  # the built-in asyncore library was removed in python 3.13
+  dependencies = lib.optionals (pythonAtLeast "3.13") [ pyasyncore ];
 
   pythonImportsCheck = [ "wsgitools" ];
 
