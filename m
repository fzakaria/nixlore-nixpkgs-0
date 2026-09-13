From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celf: fix build error
Date: Sun, 13 Sep 2026 09:32:46 +0000
Message-ID: <562834.patch.33e388e8bfc2@nixpkgs.nixlore.dev>
In-Reply-To: <562834@nixpkgs.nixlore.dev>
References: <562834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562834/commits/33e388e8bfc2ff1b3fc746cd9ffe32fb90cb70bf
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/celf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/celf/package.nix b/pkgs/by-name/ce/celf/package.nix
index 678993b613c9..2487f5b36644 100644
--- a/pkgs/by-name/ce/celf/package.nix
+++ b/pkgs/by-name/ce/celf/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  smlnj,
+  smlnj-legacy,
 }:
 
 stdenv.mkDerivation {
@@ -16,18 +16,18 @@ stdenv.mkDerivation {
     sha256 = "0slrwcxglp0sdbp6wr65cdkl5wcap2i0fqxbwqfi1q3cpb6ph6hq";
   };
 
-  buildInputs = [ smlnj ];
+  buildInputs = [ smlnj-legacy ];
 
   # (can also build with MLton)
   buildPhase = ''
-    export SMLNJ_HOME=${smlnj}
+    export SMLNJ_HOME=${smlnj-legacy}
     sml < main-export.sml
   '';
 
   installPhase = ''
     mkdir -p $out/bin
     cp .heap* $out/bin/
-    ./.mkexec ${smlnj}/bin/sml $out/bin celf
+    ./.mkexec ${smlnj-legacy}/bin/sml $out/bin celf
   '';
 
   meta = {
