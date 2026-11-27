From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmaze: use finalAttrs
Date: Fri, 27 Nov 2026 15:53:00 +0000
Message-ID: <594237.patch.b09503a32ac1@nixpkgs.nixlore.dev>
In-Reply-To: <594237@nixpkgs.nixlore.dev>
References: <594237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594237/commits/b09503a32ac1d88d4261e4caadd00224fbebee9f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmaze/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tm/tmaze/package.nix b/pkgs/by-name/tm/tmaze/package.nix
index d2233a7fdbaf..ea84e17631a2 100644
--- a/pkgs/by-name/tm/tmaze/package.nix
+++ b/pkgs/by-name/tm/tmaze/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tmaze";
   version = "1.18.0";
 
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "ur-fault";
     repo = "TMaze";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-JB3ZFoC659TNaxoMWmzFFyvzdQZwmBDdsJHz79nRyn8=";
   };
 
@@ -43,4 +43,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "tmaze";
   };
-}
+})
