From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tex-gyre-math.*: set pname
Date: Fri, 06 Feb 2026 20:21:25 +0000
Message-ID: <487742.patch.97e97d1f37bc@nixpkgs.nixlore.dev>
In-Reply-To: <487742@nixpkgs.nixlore.dev>
References: <487742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487742/commits/97e97d1f37bc38a84b51442eab123a9a68387ef7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tex-gyre-math/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/tex-gyre-math/default.nix b/pkgs/data/fonts/tex-gyre-math/default.nix
index 6e0b5cffab17..c7773ede80f1 100644
--- a/pkgs/data/fonts/tex-gyre-math/default.nix
+++ b/pkgs/data/fonts/tex-gyre-math/default.nix
@@ -44,7 +44,7 @@ let
       dotless_version = builtins.replaceStrings [ "." ] [ "" ] version;
     in
     stdenv.mkDerivation rec {
-      name = "tex-gyre-${variant}-math-${version}";
+      pname = "tex-gyre-${variant}-math";
       inherit version;
 
       src = fetchzip {
@@ -54,7 +54,7 @@ let
 
       installPhase = ''
         install -m444 -Dt $out/share/fonts/opentype opentype/*.otf
-        install -m444 -Dt $out/share/doc/${name}    doc/*.txt
+        install -m444 -Dt $out/share/doc/${pname}-${version}    doc/*.txt
       '';
 
       outputHashAlgo = "sha256";
