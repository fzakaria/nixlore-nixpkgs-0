From: "state plumber" <273540141+state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssss: convert manpage from XML before installing
Date: Mon, 10 Aug 2026 08:50:38 +0000
Message-ID: <551057.patch.26738fd1ce37@nixpkgs.nixlore.dev>
In-Reply-To: <551057@nixpkgs.nixlore.dev>
References: <551057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551057/commits/26738fd1ce37a0b84a4da6b1b6d391adc339b882
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssss/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/ssss/package.nix b/pkgs/by-name/ss/ssss/package.nix
index db85513dfeb5..d4b641cd8097 100644
--- a/pkgs/by-name/ss/ssss/package.nix
+++ b/pkgs/by-name/ss/ssss/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gmp,
   installShellFiles,
+  xmltoman,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,6 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    xmltoman
     installShellFiles
   ];
 
@@ -27,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     sed -e s@/usr/@$out/@g -i Makefile
-    cp ssss.manpage.xml ssss.1
+    xmltoman ssss.manpage.xml >ssss.1
     mkdir -p $out/bin
     echo -e 'install:\n\tcp ssss-combine ssss-split '"$out"'/bin' >>Makefile
   '';
