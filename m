From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tex-gyre-math: use installFonts hook
Date: Mon, 11 May 2026 10:52:21 +0000
Message-ID: <519004.patch.dea03223747c@nixpkgs.nixlore.dev>
In-Reply-To: <519004@nixpkgs.nixlore.dev>
References: <519004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519004/commits/dea03223747caa745ace5368e281bdea8a943e51
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tex-gyre-math/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/tex-gyre-math/default.nix b/pkgs/data/fonts/tex-gyre-math/default.nix
index dde9aa13ede6..8321991b394d 100644
--- a/pkgs/data/fonts/tex-gyre-math/default.nix
+++ b/pkgs/data/fonts/tex-gyre-math/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -52,8 +53,11 @@ let
         inherit sha256;
       };
 
-      installPhase = ''
-        install -m444 -Dt $out/share/fonts/opentype opentype/*.otf
+      nativeBuildInputs = [
+        installFonts
+      ];
+
+      postInstall = ''
         install -m444 -Dt $out/share/doc/${pname}-${version}    doc/*.txt
       '';
 
