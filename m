From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brutespray: 2.7.3 -> 2.7.9
Date: Sat, 28 Nov 2026 02:59:12 +0000
Message-ID: <594438.patch.82a251002b95@nixpkgs.nixlore.dev>
In-Reply-To: <594438@nixpkgs.nixlore.dev>
References: <594438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594438/commits/82a251002b95a97cc246be6a50e551b12a2f69c7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/br/brutespray/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index 3b74ded763a2..d9b0a0990302 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -4,20 +4,21 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   medusa,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "brutespray";
-  version = "2.7.3";
+  version = "2.7.9";
 
   src = fetchFromGitHub {
     owner = "x90skysn3k";
     repo = "brutespray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZR/PxOp7lFby804E13k35W1WwDkb7zkGpeK61gOR+34=";
+    hash = "sha256-Unmqn/uj0MAefb90Q4D3BHz/4PayjWxEFxj3VSdzv9Y=";
   };
 
-  vendorHash = "sha256-nwece9Xd1qyzFx49d6OTp6H2ls/+eWVXBKcXnh8PI1o=";
+  vendorHash = "sha256-4+AkzV6jUCNVyZXc8ldtHi6alhuoFXaiDLPBC+bP81U=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -28,6 +29,8 @@ buildGoModule (finalAttrs: {
     cp -r wordlist $out/share/brutespray/wordlist
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool to do brute-forcing from Nmap output";
     homepage = "https://github.com/x90skysn3k/brutespray";
