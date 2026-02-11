From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] axel: modernize derivation
Date: Wed, 11 Feb 2026 21:53:13 +0000
Message-ID: <489553.patch.40e95ccc96f7@nixpkgs.nixlore.dev>
In-Reply-To: <489553@nixpkgs.nixlore.dev>
References: <489553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489553/commits/40e95ccc96f7d00fc436334b862907f748eacc14
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/axel/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ax/axel/package.nix b/pkgs/by-name/ax/axel/package.nix
index 9183e500511e..38f2490df66d 100644
--- a/pkgs/by-name/ax/axel/package.nix
+++ b/pkgs/by-name/ax/axel/package.nix
@@ -10,15 +10,15 @@
   txt2man,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "axel";
   version = "2.17.14";
 
   src = fetchFromGitHub {
     owner = "axel-download-accelerator";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-5GUna5k8GhAx1Xe8n9IvXT7IO6gksxCLh+sMANlxTBM=";
+    repo = "axel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5GUna5k8GhAx1Xe8n9IvXT7IO6gksxCLh+sMANlxTBM=";
   };
 
   postPatch = ''
@@ -53,4 +53,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     mainProgram = "axel";
   };
-}
+})
