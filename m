From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redstore: fix build, modernize
Date: Mon, 18 May 2026 07:13:23 +0000
Message-ID: <521471.patch.f8b7e6c78ce9@nixpkgs.nixlore.dev>
In-Reply-To: <521471@nixpkgs.nixlore.dev>
References: <521471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521471/commits/f8b7e6c78ce93750260e4ac5dbd9aaf77e5b6919
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: https://hydra.nixos.org/build/326899035
ZHF: https://github.com/NixOS/nixpkgs/issues/503391

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/re/redstore/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redstore/package.nix b/pkgs/by-name/re/redstore/package.nix
index f78fa7e98365..c4acda5f493b 100644
--- a/pkgs/by-name/re/redstore/package.nix
+++ b/pkgs/by-name/re/redstore/package.nix
@@ -8,17 +8,28 @@
   zlib,
   librdf_raptor2,
   librdf_rasqal,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redstore";
   version = "0.5.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://www.aelius.com/njh/redstore/redstore-${finalAttrs.version}.tar.gz";
-    sha256 = "0hc1fjfbfvggl72zqx27v4wy84f5m7bp4dnwd8g41aw8lgynbgaq";
+    hash = "sha256-WL1l/aOIq0Aeatw2ctepxRHkOdlHdPzFoe9tt5x0gUE=";
   };
 
+  # source code tries to use `true` as a variable
+  # despite it being a reserved keyword
+  postPatch = ''
+    substituteInPlace ./src/redhttp/server.c --replace-fail \
+      'true' 'opt'
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     gmp
@@ -35,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "HTTP interface to Redland RDF store";
     mainProgram = "redstore";
