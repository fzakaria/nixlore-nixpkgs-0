From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfmm: unstable-2019-01-24->1.1.0, switch to finalAttrs
Date: Sun, 26 Jul 2026 01:24:28 +0000
Message-ID: <545817.patch.cdbe8054fc2d@nixpkgs.nixlore.dev>
In-Reply-To: <545817@nixpkgs.nixlore.dev>
References: <545817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545817/commits/cdbe8054fc2d42137d14c93ff82f6ef4eb23ee43
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfmm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index 133a376b8762..631603b98a66 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -10,15 +10,15 @@
   resholve,
 }:
 
-resholve.mkDerivation {
+resholve.mkDerivation (finalAttrs: {
   pname = "pdfmm";
-  version = "unstable-2019-01-24";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "jpfleury";
     repo = "pdfmm";
-    rev = "45ee7796659d23bb030bf06647f1af85e1d2b52d";
-    hash = "sha256-TOISD/2g7MwnLrtpMnfr2Ln0IiwlJVNavWl4eh/uwN0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DX/czFumKN8flrYMf1wXZRFj09rDBJtzQkHZSglghUY=";
   };
 
   dontBuild = true;
@@ -57,4 +57,4 @@ resholve.mkDerivation {
     mainProgram = "pdfmm";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
