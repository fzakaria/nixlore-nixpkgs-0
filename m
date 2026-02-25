From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lf: include icon files in the derivation
Date: Wed, 25 Feb 2026 11:19:29 +0000
Message-ID: <493991.patch.27c99e0c1911@nixpkgs.nixlore.dev>
In-Reply-To: <493991@nixpkgs.nixlore.dev>
References: <493991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493991/commits/27c99e0c1911fdadc0dccd3b6fbb77e4148b9b20
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lf/lf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lf/lf/package.nix b/pkgs/by-name/lf/lf/package.nix
index 1af0eb5e8f25..1387fbf8db4d 100644
--- a/pkgs/by-name/lf/lf/package.nix
+++ b/pkgs/by-name/lf/lf/package.nix
@@ -34,6 +34,7 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     install -D --mode=444 lf.desktop $out/share/applications/lf.desktop
+    install -D --mode=444 -t $out/etc/ etc/icons.example etc/icons_colored.example
     installManPage lf.1
     installShellCompletion etc/lf.{bash,zsh,fish}
   '';
