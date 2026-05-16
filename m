From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reredirect: fix build
Date: Sat, 16 May 2026 12:33:50 +0000
Message-ID: <520889.patch.b2cfac8b2315@nixpkgs.nixlore.dev>
In-Reply-To: <520889@nixpkgs.nixlore.dev>
References: <520889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520889/commits/b2cfac8b2315f6573c48b29eb0a2a8fe12543ea6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #516381
Failing Hydra build: https://hydra.nixos.org/build/326899233#tabs-summary
---
 pkgs/by-name/re/reredirect/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/re/reredirect/package.nix b/pkgs/by-name/re/reredirect/package.nix
index 90bb734e7a90..9e3555dba73a 100644
--- a/pkgs/by-name/re/reredirect/package.nix
+++ b/pkgs/by-name/re/reredirect/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-RHRamDo7afnJ4DlOVAqM8lQAC60YESGSMKa8Io2vcX0=";
   };
 
+  patches = [
+    # Fixes gcc-15 build.
+    (fetchpatch2 {
+      url = "https://github.com/jerome-pouiller/reredirect/commit/b85df395e18d09b54e1fb73dfe344f8f04224a83.patch";
+      hash = "sha256-RTzJrgiJGmUf0iVaSvXw/NLwWRTch1aLdDdLp50sAD8=";
+    })
+  ];
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   postFixup = ''
