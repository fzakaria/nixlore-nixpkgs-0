From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gfold: 2025.7.0 -> 2025.9.0
Date: Sat, 11 Oct 2025 17:14:34 +0000
Message-ID: <451062.patch.938de9c9895d@nixpkgs.nixlore.dev>
In-Reply-To: <451062@nixpkgs.nixlore.dev>
References: <451062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451062/commits/938de9c9895d38326cbadf6a9dee3b4d1a03bf8c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfold/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gfold/package.nix b/pkgs/by-name/gf/gfold/package.nix
index 59efe0677e21..953c38a8ff19 100644
--- a/pkgs/by-name/gf/gfold/package.nix
+++ b/pkgs/by-name/gf/gfold/package.nix
@@ -4,11 +4,12 @@
   lib,
   rustPlatform,
   testers,
+  mold,
 }:
 
 let
   pname = "gfold";
-  version = "2025.7.0";
+  version = "2025.9.0";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -17,10 +18,12 @@ rustPlatform.buildRustPackage {
     owner = "nickgerace";
     repo = "gfold";
     rev = version;
-    hash = "sha256-EWQ17aEOEZnYEe3WJpyNuC+r4tv8DP1fYFH6fII2p+8=";
+    hash = "sha256-sPvhZaDGInXH2PT8fg28m7wyDZiIE4fFScNO8WIjV9s=";
   };
 
-  cargoHash = "sha256-3hzcYPD/w2vbsSuuHNAD2Oyqw0B0PIdERGgCAvAiQpk=";
+  cargoHash = "sha256-pbIE8QXY8lYsDGdmGVsOPesVTaHRjDBSd7ihQhN2XrI=";
+
+  nativeBuildInputs = [ mold ];
 
   passthru.tests.version = testers.testVersion {
     package = gfold;
