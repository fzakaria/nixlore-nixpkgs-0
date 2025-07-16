From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.pyasynchat: fix build on sandboxed Darwin
Date: Wed, 16 Jul 2025 20:10:33 +0000
Message-ID: <425898.patch.17fda221a70c@nixpkgs.nixlore.dev>
In-Reply-To: <425898@nixpkgs.nixlore.dev>
References: <425898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425898/commits/17fda221a70ca88e87efccb6a551d2746734fd2b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the tests fail:
https://gist.github.com/al3xtjames/edd6170880bd43709b055ea12ae2be64
---
 pkgs/development/python-modules/pyasynchat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyasynchat/default.nix b/pkgs/development/python-modules/pyasynchat/default.nix
index b8f7cd764133..dd5a1df8f3ed 100644
--- a/pkgs/development/python-modules/pyasynchat/default.nix
+++ b/pkgs/development/python-modules/pyasynchat/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     "asynchat"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Make asynchat available for Python 3.12 onwards";
     homepage = "https://github.com/simonrob/pyasynchat";
