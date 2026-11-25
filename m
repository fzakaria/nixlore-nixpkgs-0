From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-annex: unbreak darwin build
Date: Wed, 25 Nov 2026 10:33:00 +0000
Message-ID: <592975.patch.6c2525163ae7@nixpkgs.nixlore.dev>
In-Reply-To: <592975@nixpkgs.nixlore.dev>
References: <592975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592975/commits/6c2525163ae7c97ea6cfe44938e4620d929717b5
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blake3 is oly supported on x86 systems
but git-annex builds fine without it on darwin

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index fb7e4338a4c5..cf78d59e32e2 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1354,6 +1354,7 @@ builtins.intersectAttrs super {
           dbus = if pkgs.stdenv.hostPlatform.isLinux then self.dbus else null;
           fdo-notify = if pkgs.stdenv.hostPlatform.isLinux then self.fdo-notify else null;
           hinotify = if pkgs.stdenv.hostPlatform.isLinux then self.hinotify else self.fsnotify;
+          blake3 = if pkgs.stdenv.hostPlatform.isx86 then self.blake3 else null;
         }
       );
 
