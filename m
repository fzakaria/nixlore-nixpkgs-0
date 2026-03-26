From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] pyxattr: render available on Darwin
Date: Thu, 26 Mar 2026 13:38:34 +0000
Message-ID: <503745.patch.bbb0801d3beb@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/bbb0801d3bebb17007eaa456710f83fb97c64cfd
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyxattr can function on Darwin as per
https://github.com/iustin/pyxattr/blob/main/setup.py#L47.

attr is not required to compile the C extension in this scenario.

The code is slightly cleaned up as well.

This was tested with `doCheck = true;` on Darwin as there's no sandbox
there.

Change-Id: Ie64bde938936407d77b833bfcbc6a675f7eb2e9d
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
(cherry picked from commit 718400d5786c4990a927e055a9645019a453d8b7)
---
 pkgs/development/python-modules/pyxattr/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index d560e74a3e93..7b5b7969e6f2 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  pkgs,
+  attr,
   fetchPypi,
+  stdenv,
   buildPythonPackage,
 }:
 
@@ -18,11 +19,12 @@ buildPythonPackage rec {
   # IOError: [Errno 95] Operation not supported (expected)
   doCheck = false;
 
-  buildInputs = with pkgs; [ attr ];
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.buildPlatform attr) attr;
 
   meta = {
     description = "Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
     license = lib.licenses.lgpl21Plus;
-    inherit (pkgs.attr.meta) platforms;
+    # Darwin doesn't need `attr` for this.
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
