From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasqal: remove erroned attribute
Date: Tue, 16 Jun 2026 20:06:57 +0000
Message-ID: <532443.patch.49b87c1c96e2@nixpkgs.nixlore.dev>
In-Reply-To: <532443@nixpkgs.nixlore.dev>
References: <532443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532443/commits/49b87c1c96e2a444e03d979d8d1dc7e3a00767f5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librdf/rasqal.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/librdf/rasqal.nix b/pkgs/development/libraries/librdf/rasqal.nix
index 7567a0624310..22e75e138816 100644
--- a/pkgs/development/libraries/librdf/rasqal.nix
+++ b/pkgs/development/libraries/librdf/rasqal.nix
@@ -28,11 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ librdf_raptor2 ];
 
-  confiugureFlags = [
-    # uses 'regex.h' as a fallback, which is preferrable
-    "--disable-pcre"
-  ];
-
   postInstall = "rm -rvf $out/share/gtk-doc";
 
   nativeCheckInputs = [ perl ];
