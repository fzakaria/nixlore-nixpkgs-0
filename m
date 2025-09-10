From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mieru: 3.19.1 -> 3.19.2
Date: Wed, 10 Sep 2025 12:51:09 +0000
Message-ID: <441759.patch.95a11e5a08d7@nixpkgs.nixlore.dev>
In-Reply-To: <441759@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759/commits/95a11e5a08d74dba1507dc7da852680c8e4bb345
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mieru/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
index 141dd691f232..75acc15933e8 100644
--- a/pkgs/by-name/mi/mieru/package.nix
+++ b/pkgs/by-name/mi/mieru/package.nix
@@ -1,18 +1,19 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
 
 buildGoModule rec {
   pname = "mieru";
-  version = "3.19.1";
+  version = "3.19.2";
 
   src = fetchFromGitHub {
     owner = "enfein";
     repo = "mieru";
     rev = "v${version}";
-    hash = "sha256-x8rddxjhmHw7J7majt4qdkXRPsfm8SATFsMxN2stN14=";
+    hash = "sha256-s5e1P9dixcvbCFqNF/dztX93sh63Wiwa052VQ3XVHI4=";
   };
 
   vendorHash = "sha256-pKcdvP38fZ2KFYNDx6I4TfmnnvWKzFDvz80xMkUojqM=";
@@ -23,6 +24,9 @@ buildGoModule rec {
     "-w"
   ];
 
+  # `__darwinAllowLocalNetworking` doesn't help
+  doCkeck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
     description = "Socks5 / HTTP / HTTPS proxy to bypass censorship";
     homepage = "https://github.com/enfein/mieru";
