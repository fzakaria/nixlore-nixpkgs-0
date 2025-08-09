From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "python313Packages.websockets: temporarily disable tests"
Date: Sat, 09 Aug 2025 22:07:51 +0000
Message-ID: <432368.patch.9f8df5b2a696@nixpkgs.nixlore.dev>
In-Reply-To: <432368@nixpkgs.nixlore.dev>
References: <432368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432368/commits/9f8df5b2a696076b8e0e55baf8e955458f7569f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 74f87a6375c9fded81a6824c6d6317d08e6dd17d.

The problematic commmit in Python 3.13.6 has been reverted, so we can now
reenable the test suite.
---
 pkgs/development/python-modules/websockets/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index 0a01b25a55c2..25ff8ada5b62 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -61,8 +61,7 @@ buildPythonPackage rec {
   '';
 
   # Tests fail on Darwin with `OSError: AF_UNIX path too long`
-  # https://github.com/python-websockets/websockets/issues/1648
-  doCheck = pythonOlder "3.13" && !stdenv.hostPlatform.isDarwin;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   pythonImportsCheck = [ "websockets" ];
 
