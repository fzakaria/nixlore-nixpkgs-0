From: "razahussain81238" <raza.hussain.81238@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Fix jj-fzf packaging: syntax fixes and update to 0.34.0
Date: Wed, 29 Oct 2025 08:08:24 +0000
Message-ID: <456681.patch.c42b16fa7ecc@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/c42b16fa7ecc4f2b7f0d5e3c6b95643e1ee30872
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 3816e2b0fe0b..1e157bd4675d 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -39,7 +39,8 @@ stdenv.mkDerivation rec {
 
     # Fix Makefile to use absolute path for env
     substituteInPlace Makefile.mk \
-      --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"\n  '';
+      --replace-fail "/usr/bin/env" "${lib.getExe coreutils \"env\"}"
+  '';
 
   buildPhase = ''
     runHook preBuild
@@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
       --replace-fail 'readonly SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"' "readonly SCRIPT_DIR=\"$out/libexec/jj-fzf\""
 
     wrapProgram $out/bin/jj-fzf \
-      --prefix PATH : ${lib.makeBinPath buildInputs}
+      --prefix PATH : "${lib.makeBinPath buildInputs}"
   '';
 
   meta = with lib; {
