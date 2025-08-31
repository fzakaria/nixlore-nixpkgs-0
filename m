From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unp: 2.0-pre9 -> 2.0
Date: Sun, 31 Aug 2025 06:31:37 +0000
Message-ID: <438820.patch.39755de04119@nixpkgs.nixlore.dev>
In-Reply-To: <438820@nixpkgs.nixlore.dev>
References: <438820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438820/commits/39755de0411953f0fc035e4714664440defeee0d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unp/package.nix | 40 ++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/un/unp/package.nix b/pkgs/by-name/un/unp/package.nix
index 66c6fefea165..1a1888b137c8 100644
--- a/pkgs/by-name/un/unp/package.nix
+++ b/pkgs/by-name/un/unp/package.nix
@@ -1,7 +1,8 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitLab,
+  installShellFiles,
   makeWrapper,
   perl,
   unzip,
@@ -20,31 +21,40 @@ let
   ++ extraBackends;
 
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "unp";
-  version = "2.0-pre9";
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perl ];
+  version = "2.0";
 
-  src = fetchurl {
-    url = "mirror://debian/pool/main/u/unp/unp_2.0~pre9.tar.xz";
-    sha256 = "1lp5vi9x1qi3b21nzv0yqqacj6p74qkl5zryzwq30rjkyvahjya1";
-    name = "unp_2.0_pre9.tar.xz";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "blade";
+    repo = "unp";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-6lYyKnNUkz9PKdn++zHe2SMdFsgaajStIdSaenbXIRo=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  buildInputs = [ perl ];
+
   dontConfigure = true;
+
   dontBuild = true;
+
   installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man1
-    install ./unp $out/bin/unp
-    install ./ucat $out/bin/ucat
-    cp debian/unp.1 $out/share/man/man1
+    runHook preInstall
 
+    installBin unp ucat
+    installManPage debian/unp.1
     wrapProgram $out/bin/unp \
       --prefix PATH : ${lib.makeBinPath runtime_bins}
     wrapProgram $out/bin/ucat \
       --prefix PATH : ${lib.makeBinPath runtime_bins}
+
+    runHook postInstall
   '';
 
   meta = with lib; {
@@ -54,4 +64,4 @@ stdenv.mkDerivation {
     maintainers = [ maintainers.timor ];
     platforms = platforms.all;
   };
-}
+})
