From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intltool: enable strictDeps
Date: Wed, 21 Oct 2026 21:45:05 +0000
Message-ID: <577037.patch.b8e39ec09299@nixpkgs.nixlore.dev>
In-Reply-To: <577037@nixpkgs.nixlore.dev>
References: <577037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577037/commits/b8e39ec092993d336e335b9aa82b181bfe987790
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intltool/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/in/intltool/package.nix b/pkgs/by-name/in/intltool/package.nix
index 111b08d4111f..7576bde5445e 100644
--- a/pkgs/by-name/in/intltool/package.nix
+++ b/pkgs/by-name/in/intltool/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   gettext,
   perlPackages,
+  bashNonInteractive,
   buildPackages,
 }:
 
@@ -33,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     XMLParser
   ];
+
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   propagatedBuildInputs = [
     gettext
   ]
@@ -41,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     XMLParser
   ]);
 
+  strictDeps = true;
+
   postInstall = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     for f in $out/bin/*; do
       substituteInPlace $f --replace "${buildPackages.perl}" "${perlPackages.perl}"
