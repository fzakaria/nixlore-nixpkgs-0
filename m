From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tig: prefer git that's in PATH over the bundled one
Date: Wed, 11 Feb 2026 08:36:53 +0000
Message-ID: <489353.patch.f66438c6903a@nixpkgs.nixlore.dev>
In-Reply-To: <489353@nixpkgs.nixlore.dev>
References: <489353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489353/commits/f66438c6903af701976faba9a26d6849c664dde7
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make git in your PATH win
---
 pkgs/by-name/ti/tig/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tig/package.nix b/pkgs/by-name/ti/tig/package.nix
index 306fdf907fca..a593723f6d6f 100644
--- a/pkgs/by-name/ti/tig/package.nix
+++ b/pkgs/by-name/ti/tig/package.nix
@@ -73,8 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     # ZSH can be used (Completion/Unix/Command/_git: "_tig () { _git-log }"):
     #install -D contrib/tig-completion.zsh $out/share/zsh/site-functions/_tig
 
+    # Prefer the git in PATH, but add a fallback one in case there isn't one.
     wrapProgram $out/bin/tig \
-      --prefix PATH ':' "${git}/bin"
+      --suffix PATH ':' "${git}/bin"
   '';
 
   outputs = [
