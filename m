From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-wormhole: 0.20.0 -> 0.21.0
Date: Sat, 25 Oct 2025 08:19:26 +0000
Message-ID: <455476.patch.041b74115dca@nixpkgs.nixlore.dev>
In-Reply-To: <455476@nixpkgs.nixlore.dev>
References: <455476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455476/commits/041b74115dcaaa10b7b9ac73d5ec0e0edeec57a6
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/magic-wormhole/magic-wormhole/blob/refs/tags/0.21.0/NEWS.md
https://github.com/magic-wormhole/magic-wormhole/compare/refs/tags/0.20.0...refs/tags/0.21.0
---
 .../python-modules/magic-wormhole/default.nix  | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index 810a97f6e641..850224bbeb70 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
 
   # build-system
@@ -32,8 +31,9 @@
   # tests
   net-tools,
   unixtools,
-  magic-wormhole-transit-relay,
+  hypothesis,
   magic-wormhole-mailbox-server,
+  magic-wormhole-transit-relay,
   pytestCheckHook,
   pytest-twisted,
 
@@ -42,25 +42,16 @@
 
 buildPythonPackage rec {
   pname = "magic-wormhole";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "magic-wormhole";
     repo = "magic-wormhole";
     tag = version;
-    hash = "sha256-YjzdznZZ/0YTU83f3jlOr6+yOWQ++R1wU9IZDrfAMpo=";
+    hash = "sha256-gsNdV6JvxsdlyPOSn07nTrvU4ju+3si3SQhyN8ZX/ac=";
   };
 
-  patches = [
-    # TODO: drop when updating beyond version 0.20.0
-    (fetchpatch {
-      name = "SubchannelDemultiplex._pending_opens-fix-type.patch";
-      url = "https://github.com/magic-wormhole/magic-wormhole/commit/6d7f48786b5506df5b6a254bc4e37f6bf5d75593.patch";
-      hash = "sha256-28YH3enyQ9rTT56OU7FfFonb9l8beJ9QRgPoItzrgu4=";
-    })
-  ];
-
   postPatch =
     # enable tests by fixing the location of the wormhole binary
     ''
@@ -106,6 +97,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    hypothesis
     magic-wormhole-mailbox-server
     magic-wormhole-transit-relay
     pytestCheckHook
