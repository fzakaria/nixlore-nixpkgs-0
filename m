From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seqtk: 1.4 -> 1.5
Date: Sat, 27 Sep 2025 02:33:30 +0000
Message-ID: <446516.patch.b184a2fcd8fa@nixpkgs.nixlore.dev>
In-Reply-To: <446516@nixpkgs.nixlore.dev>
References: <446516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446516/commits/b184a2fcd8fa0e59c1bab96ca8210cb9f20a1ec8
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lh3/seqtk/compare/v1.4...v1.5
---
 pkgs/by-name/se/seqtk/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/se/seqtk/package.nix b/pkgs/by-name/se/seqtk/package.nix
index 5e223163500b..362507734e6a 100644
--- a/pkgs/by-name/se/seqtk/package.nix
+++ b/pkgs/by-name/se/seqtk/package.nix
@@ -7,15 +7,15 @@
   isa-l,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "seqtk";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "lh3";
     repo = "seqtk";
-    rev = "v${version}";
-    hash = "sha256-W6IUn7R9tlnWrKe/qOHJL+43AL4EZB7zj7M5u9l83WE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IQYBs3hUlV9fr8F2SL//houKKEq0nFViq9ulOppRMcM=";
   };
 
   buildInputs = [
@@ -29,16 +29,18 @@ stdenv.mkDerivation rec {
     "BINDIR=$(out)/bin"
   ];
 
+  hardeningDisable = [ "format" ];
+
   preInstall = ''
     mkdir -p "$out/bin"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Toolkit for processing sequences in FASTA/Q formats";
     mainProgram = "seqtk";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/lh3/seqtk";
-    platforms = platforms.all;
-    maintainers = with maintainers; [ bwlang ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ bwlang ];
   };
-}
+})
