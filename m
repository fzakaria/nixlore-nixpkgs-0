From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icon-naming-utils: enable strictDeps
Date: Mon, 13 Apr 2026 11:36:34 +0000
Message-ID: <509531.patch.a6e5ff5e50da@nixpkgs.nixlore.dev>
In-Reply-To: <509531@nixpkgs.nixlore.dev>
References: <509531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509531/commits/a6e5ff5e50da8f152f520a2e2003a95b64e65a52
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconnamingutils/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/iconnamingutils/package.nix b/pkgs/by-name/ic/iconnamingutils/package.nix
index ff242e85a2e5..66b8a239e97a 100644
--- a/pkgs/by-name/ic/iconnamingutils/package.nix
+++ b/pkgs/by-name/ic/iconnamingutils/package.nix
@@ -15,11 +15,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "071fj2jm5kydlz02ic5sylhmw6h2p3cgrm3gwdfabinqkqcv4jh4";
   };
 
+  nativeBuildInputs = [
+    (perl.withPackages (p: [ p.XMLSimple ]))
+  ];
+
   buildInputs = [
     librsvg
-    (perl.withPackages (p: [ p.XMLSimple ]))
   ];
 
+  strictDeps = true;
+
   meta = {
     homepage = "https://tango.freedesktop.org/Standard_Icon_Naming_Specification";
     platforms = with lib.platforms; linux ++ darwin;
