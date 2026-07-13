From: "Stephen Checkoway" <s@pahtak.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rbenv: use installManPage to install the man page
Date: Mon, 13 Jul 2026 17:39:19 +0000
Message-ID: <541542.patch.25475c7ec191@nixpkgs.nixlore.dev>
In-Reply-To: <541542@nixpkgs.nixlore.dev>
References: <541542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541542/commits/25475c7ec19158c94aa40be5caf9308899bb57a7
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use installManPage rather than creating the directory and compressing
the file explicitly.
---
 pkgs/by-name/rb/rbenv/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
index e5994e79f861..1e59610fadb5 100644
--- a/pkgs/by-name/rb/rbenv/package.nix
+++ b/pkgs/by-name/rb/rbenv/package.nix
@@ -28,8 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     mv libexec $out
     ln -s $out/libexec/rbenv $out/bin/rbenv
-    mkdir -p $out/share/man/man1
-    gzip -c share/man/man1/rbenv.1 >$out/share/man/man1/rbenv.1.gz
+    installManPage share/man/man1/rbenv.1
 
     installShellCompletion --zsh completions/_rbenv
     installShellCompletion --bash completions/rbenv.bash
