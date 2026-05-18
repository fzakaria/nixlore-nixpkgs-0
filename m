From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] liberation_ttf: use installFonts hook
Date: Mon, 18 May 2026 15:52:07 +0000
Message-ID: <521626.patch.39f7e919f2e2@nixpkgs.nixlore.dev>
In-Reply-To: <521626@nixpkgs.nixlore.dev>
References: <521626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521626/commits/39f7e919f2e29d9d0965d2898535a399cdd8d5c1
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/liberation-fonts/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/liberation-fonts/default.nix b/pkgs/data/fonts/liberation-fonts/default.nix
index bf211347e022..6a13ca682586 100644
--- a/pkgs/data/fonts/liberation-fonts/default.nix
+++ b/pkgs/data/fonts/liberation-fonts/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fontforge,
+  installFonts,
   python3,
 }:
 let
@@ -10,6 +11,7 @@ let
 
   commonNativeBuildInputs = [
     fontforge
+    installFonts
     python3
   ];
   common =
@@ -34,12 +36,14 @@ let
       inherit nativeBuildInputs postPatch;
 
       installPhase = ''
-        find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
+        runHook preInstall
 
         for i in ${toString docsToInstall}; do
           # not all docs exist in all versions
           install -m444 -Dt $out/share/doc/${pname}-${version} $i || true
         done
+
+        runHook postInstall
       '';
 
       meta = {
