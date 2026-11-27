From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windowtolayer: use finalAttrs
Date: Fri, 27 Nov 2026 15:32:53 +0000
Message-ID: <594229.patch.28f4dbf63229@nixpkgs.nixlore.dev>
In-Reply-To: <594229@nixpkgs.nixlore.dev>
References: <594229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594229/commits/28f4dbf6322924be7a7511978927994835222570
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windowtolayer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/windowtolayer/package.nix b/pkgs/by-name/wi/windowtolayer/package.nix
index fc83ce2f9d39..c78d12cb4d8a 100644
--- a/pkgs/by-name/wi/windowtolayer/package.nix
+++ b/pkgs/by-name/wi/windowtolayer/package.nix
@@ -6,7 +6,7 @@
   rustfmt,
   nix-update-script,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "windowtolayer";
   version = "0.3.1";
 
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
     domain = "gitlab.freedesktop.org";
     owner = "mstoeckl";
     repo = "windowtolayer";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TUet9DqLMsY34Mb9t4IKr3Z/JxrPgvufzanHI4D9dZg=";
   };
 
@@ -35,4 +35,4 @@ rustPlatform.buildRustPackage rec {
     platforms = with lib.platforms; linux ++ freebsd;
     maintainers = with lib.maintainers; [ anomalocaris ];
   };
-}
+})
