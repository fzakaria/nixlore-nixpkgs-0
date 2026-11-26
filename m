From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-lang: use finalAttrs
Date: Thu, 26 Nov 2026 14:56:13 +0000
Message-ID: <593673.patch.7e29b320a151@nixpkgs.nixlore.dev>
In-Reply-To: <593673@nixpkgs.nixlore.dev>
References: <593673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593673/commits/7e29b320a15132f199c66b9b8d83005fd73b7e80
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index 5f644a09f661..3a10aa1633ab 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -18,14 +18,14 @@
   zsh,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "amber-lang";
   version = "0.6.0-alpha";
 
   src = fetchFromGitHub {
     owner = "amber-lang";
     repo = "amber";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-pyMsxb9XPtseroH2MORhMOg9+iaLyoxmgpUTCej+i+Y=";
   };
 
@@ -109,4 +109,4 @@ rustPlatform.buildRustPackage rec {
       ilai-deutel
     ];
   };
-}
+})
