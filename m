From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] ocamlPackages.asai: small cleaning
Date: Mon, 24 Nov 2025 23:04:46 +0000
Message-ID: <464722.patch.ff9bc993cd49@nixpkgs.nixlore.dev>
In-Reply-To: <464722@nixpkgs.nixlore.dev>
References: <464722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464722/commits/ff9bc993cd49a14714b8c3beed13cf4ece07167e
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/asai/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asai/default.nix b/pkgs/development/ocaml-modules/asai/default.nix
index 2a5a59895b6e..bf5e1a33ee28 100644
--- a/pkgs/development/ocaml-modules/asai/default.nix
+++ b/pkgs/development/ocaml-modules/asai/default.nix
@@ -6,7 +6,7 @@
   bwd,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "asai";
   version = "0.3.1";
 
@@ -14,8 +14,8 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "RedPRL";
-    repo = pname;
-    rev = version;
+    repo = "asai";
+    tag = finalAttrs.version;
     hash = "sha256-IpRLX7umpmlNt2uV2MB+YvjAvNk0+gl5plbBExVvcdM=";
   };
 
@@ -28,6 +28,6 @@ buildDunePackage rec {
     description = "Library for constructing and printing compiler diagnostics";
     homepage = "https://redprl.org/asai/asai/";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.vbgl ];
+    maintainers = with lib.maintainers; [ vbgl ];
   };
-}
+})
