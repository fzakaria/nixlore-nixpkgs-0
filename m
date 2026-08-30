From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.steamodd: use finalAttrs and enable __structuredAttrs
Date: Sun, 30 Aug 2026 11:48:54 +0000
Message-ID: <557988.patch.8b31c10bfaa7@nixpkgs.nixlore.dev>
In-Reply-To: <557988@nixpkgs.nixlore.dev>
References: <557988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557988/commits/8b31c10bfaa7d461e7922ac6b405efb1dec9e05d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/steamodd/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/steamodd/default.nix b/pkgs/development/python-modules/steamodd/default.nix
index 4f5bcd959a09..7e09f0cbd233 100644
--- a/pkgs/development/python-modules/steamodd/default.nix
+++ b/pkgs/development/python-modules/steamodd/default.nix
@@ -5,16 +5,18 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "steamodd";
   version = "5.0";
 
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Lagg";
     repo = "steamodd";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ySAyCOI1ISuBQ/5+UHSQVji76ZDRGjdVwlBAY9tnSmE=";
   };
 
@@ -40,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
