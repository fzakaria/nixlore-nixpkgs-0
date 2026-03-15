From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] tex-gyre-math: use installFonts hook
Date: Sun, 15 Mar 2026 11:02:24 +0000
Message-ID: <500040.patch.77c2c9b65636@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040/commits/77c2c9b65636601a199a5fb5bb4dea8db37b65ae
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tex-gyre-math/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/tex-gyre-math/default.nix b/pkgs/data/fonts/tex-gyre-math/default.nix
index c7773ede80f1..516e05ee65c5 100644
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
 
+      nativeBuildInputs = [
+        installFonts
+      ];
+
       installPhase = ''
-        install -m444 -Dt $out/share/fonts/opentype opentype/*.otf
         install -m444 -Dt $out/share/doc/${pname}-${version}    doc/*.txt
       '';
 
