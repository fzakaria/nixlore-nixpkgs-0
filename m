From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] _2bwm: use finalAttrs, strictDeps, structuredAttrs, switch to hash and tag
Date: Thu, 02 Jul 2026 13:57:24 +0000
Message-ID: <537812.patch.f67a2e4ec4ad@nixpkgs.nixlore.dev>
In-Reply-To: <537812@nixpkgs.nixlore.dev>
References: <537812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537812/commits/f67a2e4ec4adf4496c577f99ea49e7d4397c4f58
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini Pro 3.5
---
 pkgs/applications/window-managers/2bwm/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
index 026316076cc7..40d3c6aa013a 100644
--- a/pkgs/applications/window-managers/2bwm/default.nix
+++ b/pkgs/applications/window-managers/2bwm/default.nix
@@ -11,20 +11,23 @@
   xcbutilxrm,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "0.3";
   pname = "2bwm";
 
   src = fetchFromGitHub {
     owner = "venam";
     repo = "2bwm";
-    rev = "v${version}";
-    sha256 = "1xwib612ahv4rg9yl5injck89dlpyp5475xqgag0ydfd0r4sfld7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p1GnSQbNNQ+eeriXQ8r1l7aEJpM2FurTy2RDJYJZkfc=";
   };
 
   # Allow users to set their own list of patches
   patches = config."2bwm".patches or [ ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
   buildInputs = [
@@ -45,4 +48,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.unix;
   };
-}
+})
