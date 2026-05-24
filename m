From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oldsindhi: use installFonts
Date: Sun, 24 May 2026 20:13:10 +0000
Message-ID: <523749.patch.7985b58c3afb@nixpkgs.nixlore.dev>
In-Reply-To: <523749@nixpkgs.nixlore.dev>
References: <523749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523749/commits/7985b58c3afb0dba4a83faf4aafac475efc844a0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/oldsindhi/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/oldsindhi/package.nix b/pkgs/by-name/ol/oldsindhi/package.nix
index c01d5b2393f1..590451d8d6ad 100644
--- a/pkgs/by-name/ol/oldsindhi/package.nix
+++ b/pkgs/by-name/ol/oldsindhi/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,10 +14,11 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-jOcl+mo6CJ9Lnn3nAUiXXHCJssovVgLoPrbGxj4uzQs=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   installPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/fonts/truetype *.ttf
     install -m444 -Dt $out/share/doc/${pname}-${version} README *.txt
 
     runHook postInstall
