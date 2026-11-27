From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spade: use finalAttrs
Date: Fri, 27 Nov 2026 16:52:58 +0000
Message-ID: <594261.patch.26e7ca12911b@nixpkgs.nixlore.dev>
In-Reply-To: <594261@nixpkgs.nixlore.dev>
References: <594261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594261/commits/26e7ca12911b33c2f934bec85747232af8d1a583
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spade/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index b98fe267a4f0..f492e27573c7 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -16,14 +16,14 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spade";
   version = "0.21.0";
 
   src = fetchFromCodeberg {
     owner = "spade-lang";
     repo = "spade";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-NzPF0AtqylQTgFVDtipHZt06rGRPXkHfR708UoxOpHE=";
     # only needed for vatch, which contains test data
     fetchSubmodules = true;
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage rec {
     # rust + gitlab + fetchgit is a rare combo
     (writeScript "update-spade" ''
       VERSION="$(
-        ${lib.getExe git} ls-remote --tags --sort -version:refname ${lib.escapeShellArg src.gitRepoUrl} \
+        ${lib.getExe git} ls-remote --tags --sort -version:refname ${lib.escapeShellArg finalAttrs.src.gitRepoUrl} \
           | cut -f2 | grep ^refs/tags/v | cut -d/ -f3- | cut -c2- \
           | sort --version-sort --reverse | head -n1
       )"
@@ -90,4 +90,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ pbsds ];
     mainProgram = "spade";
   };
-}
+})
