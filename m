From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inxi: use installShellFiles
Date: Sun, 08 Feb 2026 15:33:06 +0000
Message-ID: <488373.patch.c00797869439@nixpkgs.nixlore.dev>
In-Reply-To: <488373@nixpkgs.nixlore.dev>
References: <488373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488373/commits/c007978694397c642a3748a53808d938ba749c09
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inxi/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index dad1b5acad3c..760e76837010 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -5,6 +5,7 @@
   perl,
   perlPackages,
   makeWrapper,
+  installShellFiles,
   ps,
   dnsutils, # dig is recommended for multiple categories
   withRecommends ? false, # Install (almost) all recommended tools (see --recommends)
@@ -72,17 +73,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GpXfLLJhM4L9TB8Qw38uaCCwtCmBYg9nrVC001kDckc=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
   buildInputs = [ perl ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp inxi $out/bin/
+    installBin inxi
     wrapProgram $out/bin/inxi \
       --set PERL5LIB "${perlPackages.makePerlPath (with perlPackages; [ CpanelJSONXS ])}" \
       ${prefixPath programs}
-    mkdir -p $out/share/man/man1
-    cp inxi.1 $out/share/man/man1/
+    installManPage inxi.1
   '';
 
   meta = {
