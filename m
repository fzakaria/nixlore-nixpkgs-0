From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] speechd: add version test
Date: Sun, 14 Dec 2025 17:35:04 +0000
Message-ID: <470797.patch.035470c362f5@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797/commits/035470c362f52be21814e25c28494f980adce548
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index f0779bb3e7c3..9bc82d04850e 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   fetchurl,
   fetchpatch,
+  testers,
   python3Packages,
   gettext,
   itstool,
@@ -149,7 +150,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.tests.nixos = nixosTests.speechd;
+  passthru = {
+    tests = lib.optionalAttrs (!libsOnly) {
+      nixos = nixosTests.speechd;
+
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
 
   meta = {
     description =
