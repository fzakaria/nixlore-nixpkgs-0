From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swim: use finalAttrs
Date: Fri, 27 Nov 2026 15:57:17 +0000
Message-ID: <594239.patch.cc231fa388cb@nixpkgs.nixlore.dev>
In-Reply-To: <594239@nixpkgs.nixlore.dev>
References: <594239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594239/commits/cc231fa388cb36372d226938e28d1bc64821f6a2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swim/package.nix b/pkgs/by-name/sw/swim/package.nix
index 2036eaf86d1d..417937b721e3 100644
--- a/pkgs/by-name/sw/swim/package.nix
+++ b/pkgs/by-name/sw/swim/package.nix
@@ -9,14 +9,14 @@
   git,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swim";
   version = "0.21.0";
 
   src = fetchFromCodeberg {
     owner = "spade-lang";
     repo = "swim";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-JwD3cehXXgLMDgu0b8kiKK/Gf25bEUyP6KSLjKLzOgA=";
   };
 
@@ -56,4 +56,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ pbsds ];
     mainProgram = "swim";
   };
-}
+})
