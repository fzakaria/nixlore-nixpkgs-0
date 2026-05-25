From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kubeval: modernize derivation
Date: Mon, 25 May 2026 14:46:28 +0000
Message-ID: <524046.patch.ed079ded3d55@nixpkgs.nixlore.dev>
In-Reply-To: <524046@nixpkgs.nixlore.dev>
References: <524046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524046/commits/ed079ded3d55fdba7505538259cdd0b6e14e35d4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeval/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kubeval/package.nix b/pkgs/by-name/ku/kubeval/package.nix
index a27d056d10a9..e48c67c5dc0b 100644
--- a/pkgs/by-name/ku/kubeval/package.nix
+++ b/pkgs/by-name/ku/kubeval/package.nix
@@ -5,15 +5,15 @@
   fetchpatch,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "kubeval";
   version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "instrumenta";
     repo = "kubeval";
-    rev = "v${version}";
-    sha256 = "sha256-pwJOV7V78H2XaMiiJvKMcx0dEwNDrhgFHmCRLAwMirg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pwJOV7V78H2XaMiiJvKMcx0dEwNDrhgFHmCRLAwMirg=";
   };
 
   patches = [
@@ -21,7 +21,7 @@ buildGoModule rec {
     (fetchpatch {
       name = "bump-golang.org/x/sys.patch";
       url = "https://github.com/instrumenta/kubeval/commit/d64502b04d9e1b85fd3d5509049adb50f3e39954.patch";
-      sha256 = "sha256-S/lgwdykFLU2QZRW927fgCPxaIAMK3vSqmH08pXBQxM=";
+      hash = "sha256-S/lgwdykFLU2QZRW927fgCPxaIAMK3vSqmH08pXBQxM=";
     })
   ];
 
@@ -39,4 +39,4 @@ buildGoModule rec {
       nicknovitski
     ];
   };
-}
+})
