From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elmPackages: fix mistaken path to root in update script
Date: Sat, 14 Nov 2026 21:30:48 +0000
Message-ID: <588358.patch.7af10387e6ee@nixpkgs.nixlore.dev>
In-Reply-To: <588358@nixpkgs.nixlore.dev>
References: <588358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358/commits/7af10387e6eeee2fdecd99f90f7640485acf1d68
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the update script already has a '-I nixpkgs=../../../..' on the
previous line.  it's not obvious how nix-shell would interpret this
argument, but it seems likely that it's causing the entire nixpkgs
clone to be copied into the nix store.

at any rate, the update script seems to work fine without it.
---
 pkgs/development/compilers/elm/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh
index 661ff47c8068..1e22be394f3d 100755
--- a/pkgs/development/compilers/elm/update.sh
+++ b/pkgs/development/compilers/elm/update.sh
@@ -1,6 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=../../../..
-#!nix-shell --pure -p nix cacert cabal2nix elm2nix nixfmt -i bash ../../../..
+#!nix-shell --pure -p nix cacert cabal2nix elm2nix nixfmt -i bash
 
 set -o errexit
 set -o nounset
