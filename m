From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.magic-wormhole-transit-relay: 0.4.0 -> 0.5.0
Date: Thu, 12 Mar 2026 10:25:08 +0000
Message-ID: <499208.patch.175c83039303@nixpkgs.nixlore.dev>
In-Reply-To: <499208@nixpkgs.nixlore.dev>
References: <499208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499208/commits/175c8303930386dadc2d447f005f19bc296a7b33
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/magic-wormhole/magic-wormhole-transit-relay/compare/refs/tags/0.4.0...refs/tags/0.5.0
https://github.com/magic-wormhole/magic-wormhole-transit-relay/blob/refs/tags/0.5.0/NEWS.md
---
 .../magic-wormhole-transit-relay/default.nix      | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
index e92d2b0ec273..c58017f7bf77 100644
--- a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   autobahn,
   twisted,
@@ -12,25 +11,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "magic-wormhole-transit-relay";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "magic-wormhole";
     repo = "magic-wormhole-transit-relay";
     tag = finalAttrs.version;
-    hash = "sha256-AKLmiOlxNDd8rxNeWTDTPxtSoEyTGZ5PMLgyVxcIHcg=";
+    hash = "sha256-UhV0M8Nl9Y850PQcJoDyIvIPRyBS8gyF2Ub9qF3aq0U=";
   };
 
-  patches = [
-    # TODO: drop when updating beyond version 0.4.0
-    (fetchpatch {
-      name = "stock-Twisted-testing-reactor-seems-to-work.patch";
-      url = "https://github.com/magic-wormhole/magic-wormhole-transit-relay/commit/3abb80fd5e55bd0ba8ee66278ccf76be5f904622.patch";
-      hash = "sha256-qMaJ58kPWvEfnSZiFzxO6GlkBiyVMsgGDEa1deITZco=";
-    })
-  ];
-
   postPatch = ''
     # Passing the environment to twistd is necessary to preserve Python's site path.
     substituteInPlace src/wormhole_transit_relay/test/test_backpressure.py --replace-fail \
@@ -42,7 +32,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     autobahn
-    setuptools # pkg_resources is referenced at runtime
     twisted
   ];
 
