From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] perlPackages.Imager: 1.034 -> 1.035
Date: Tue, 15 Sep 2026 02:57:32 +0000
Message-ID: <563418.patch.3629b02a8aa9@nixpkgs.nixlore.dev>
In-Reply-To: <563418@nixpkgs.nixlore.dev>
References: <563418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563418/commits/3629b02a8aa90b24c7b918d6188ccaafb7ba8b21
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-73639.

Drops two CVE-2026-73638 patches included in 1.035.

Assisted-by: Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 017848e72b09..1175786f8bb8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17252,26 +17252,11 @@ with self;
 
   Imager = buildPerlPackage rec {
     pname = "Imager";
-    version = "1.034";
+    version = "1.035";
     src = fetchurl {
       url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-${version}.tar.gz";
-      hash = "sha256-hrWizXGna4QJJJFSGl1WI4Qo8sN1AYMsmVxaMxJg+AM=";
+      hash = "sha256-W6BYrMmLtb+QK6/XTNKwepS7GVrmYWxEC1RwFIBv6xc=";
     };
-    # Remove when updating to the first release containing both fixes.
-    patches = [
-      (fetchpatch2 {
-        name = "fix-32-bit-exif-ifd-offset-checks.patch";
-        url = "https://github.com/tonycoz/imager/commit/48ba8ac0749f89466b6e6681fb88cbdb51086ebd.patch?full_index=1";
-        includes = [ "imexif.c" ];
-        hash = "sha256-rpUeTsgSkCdzJsy3Ny0rU+KNL6xkSosfkDqzFb813Wo=";
-      })
-      (fetchpatch2 {
-        name = "fix-32-bit-exif-limit-checks.patch";
-        url = "https://github.com/tonycoz/imager/commit/6f1fd003a8e48c7e6e58b7019a04cc71bbfec2c3.patch?full_index=1";
-        includes = [ "imexif.c" ];
-        hash = "sha256-Ct7T/JHuxAIAjjuzoUhdAPlp0qPYKRQQqejsrcGXPko=";
-      })
-    ];
     buildInputs = [
       pkgs.freetype
       pkgs.fontconfig
