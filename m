From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-form-tags: enable strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 14:53:41 +0000
Message-ID: <595603.patch.900b3b40345b@nixpkgs.nixlore.dev>
In-Reply-To: <595603@nixpkgs.nixlore.dev>
References: <595603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595603/commits/900b3b40345b50879272b20312b6b1718898a663
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-from-tags/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tr/tree-from-tags/package.nix b/pkgs/by-name/tr/tree-from-tags/package.nix
index eb571a41ddf4..7cb32f6acb32 100644
--- a/pkgs/by-name/tr/tree-from-tags/package.nix
+++ b/pkgs/by-name/tr/tree-from-tags/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   bundlerEnv,
+  bashNonInteractive,
   ruby,
   fetchFromGitHub,
 }:
@@ -25,10 +26,13 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
+    bashNonInteractive
     gems
     ruby
   ];
 
+  strictDeps = true;
+
   installPhase = ''
     mkdir -p $out/{bin,share}
     cp tree-from-tags.rb $out/share/
@@ -41,6 +45,8 @@ stdenv.mkDerivation {
     chmod +x $bin
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Create file hierarchies from media tags";
     homepage = "https://www.emacswiki.org/emacs/Bongo";
