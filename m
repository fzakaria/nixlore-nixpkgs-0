From: "Rob Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: reference version by envar in build
Date: Sun, 29 Mar 2026 04:49:23 +0000
Message-ID: <504603.patch.e6f6584f8fda@nixpkgs.nixlore.dev>
In-Reply-To: <504603@nixpkgs.nixlore.dev>
References: <504603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504603/commits/e6f6584f8fda7761c3dcd287f009aa496ea7e424
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for the version to be modified by overrideAttrs.
---
 pkgs/by-name/zs/zsh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index cd90c2a472a6..ca60e59e0c61 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -162,7 +162,7 @@ stdenv.mkDerivation {
         }
         mv $out/etc/zshenv $out/etc/zshenv_zwc_is_used
 
-        rm $out/bin/zsh-${version}
+        rm $out/bin/zsh-$version
         mkdir -p $out/share/doc/
         mv $out/share/zsh/htmldoc $out/share/doc/zsh-$version
   '';
