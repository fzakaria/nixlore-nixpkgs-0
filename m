From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hakuin: modernize
Date: Wed, 05 Aug 2026 21:17:07 +0000
Message-ID: <549672.patch.6516a6b0d4bb@nixpkgs.nixlore.dev>
In-Reply-To: <549672@nixpkgs.nixlore.dev>
References: <549672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549672/commits/6516a6b0d4bb0eb9873be4c89f7477bf08cfda10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hakuin/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hakuin/default.nix b/pkgs/development/python-modules/hakuin/default.nix
index 9d1469a9c2ba..1f760768a110 100644
--- a/pkgs/development/python-modules/hakuin/default.nix
+++ b/pkgs/development/python-modules/hakuin/default.nix
@@ -10,15 +10,17 @@
   sqlglot,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hakuin";
   version = "0.2.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "pruzko";
     repo = "hakuin";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-97nh+woUsCXcoO2i5KprCwJiE24V3mg91qcNgy7bpgg=";
   };
 
@@ -45,4 +47,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "hk";
   };
-}
+})
