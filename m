From: "Benjamin Levesque" <14175665+benjlevesque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalingo: add completions for bash and zsh
Date: Thu, 18 Sep 2025 10:30:57 +0000
Message-ID: <443997.patch.35cd82e03771@nixpkgs.nixlore.dev>
In-Reply-To: <443997@nixpkgs.nixlore.dev>
References: <443997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443997/commits/35cd82e0377133a9f0006dbb6c942d519c1dc0b0
X-GitHub-Login: benjlevesque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalingo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
index b42373486121..0dd7cc0575c9 100644
--- a/pkgs/by-name/sc/scalingo/package.nix
+++ b/pkgs/by-name/sc/scalingo/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 buildGoModule rec {
@@ -21,8 +22,12 @@ buildGoModule rec {
     export HOME=$TMPDIR
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
     rm $out/bin/dists
+    installShellCompletion --cmd scalingo \
+     --bash cmd/autocomplete/scripts/scalingo_complete.bash \
+     --zsh cmd/autocomplete/scripts/scalingo_complete.zsh
   '';
 
   meta = with lib; {
