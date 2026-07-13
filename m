From: "Stephen Checkoway" <s@pahtak.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rbenv: install the man page
Date: Mon, 13 Jul 2026 17:39:18 +0000
Message-ID: <541542.patch.40924799a973@nixpkgs.nixlore.dev>
In-Reply-To: <541542@nixpkgs.nixlore.dev>
References: <541542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541542/commits/40924799a9733fc7da95ba44ed8c63a07343e2de
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compress and install the man page to `$out/share/man/man1`.

Fixes: #541138
---
 pkgs/by-name/rb/rbenv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
index 5d4f6928b373..e5994e79f861 100644
--- a/pkgs/by-name/rb/rbenv/package.nix
+++ b/pkgs/by-name/rb/rbenv/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     mv libexec $out
     ln -s $out/libexec/rbenv $out/bin/rbenv
+    mkdir -p $out/share/man/man1
+    gzip -c share/man/man1/rbenv.1 >$out/share/man/man1/rbenv.1.gz
 
     installShellCompletion --zsh completions/_rbenv
     installShellCompletion --bash completions/rbenv.bash
