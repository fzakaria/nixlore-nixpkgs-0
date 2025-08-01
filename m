From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.magic-wormhole-transit-relay: fix build against twisted 25.5.0
Date: Fri, 01 Aug 2025 10:01:10 +0000
Message-ID: <430072.patch.2a06a134db86@nixpkgs.nixlore.dev>
In-Reply-To: <430072@nixpkgs.nixlore.dev>
References: <430072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430072/commits/2a06a134db86f51b1ebd49e27cce25c63efd35f5
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../magic-wormhole-transit-relay/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
index 761e7deff0e9..3c3e46f92c0e 100644
--- a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   setuptools,
   autobahn,
   twisted,
@@ -19,6 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-kS2DXaIbESZsdxEdybXlgAJj/AuY8KF5liJn30GBnow=";
   };
 
+  patches = [
+    # TODO: drop when updating beyond version 0.4.0
+    (fetchpatch {
+      name = "stock-Twisted-testing-reactor-seems-to-work.patch";
+      url = "https://github.com/magic-wormhole/magic-wormhole-transit-relay/commit/3abb80fd5e55bd0ba8ee66278ccf76be5f904622.patch";
+      hash = "sha256-qMaJ58kPWvEfnSZiFzxO6GlkBiyVMsgGDEa1deITZco=";
+    })
+  ];
+
   postPatch = ''
     # Passing the environment to twistd is necessary to preserve Python's site path.
     substituteInPlace src/wormhole_transit_relay/test/test_backpressure.py --replace-fail \
