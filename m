From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scid: fix the build after `enable stubs by default` change
Date: Sun, 14 Jun 2026 20:22:06 +0000
Message-ID: <531779.patch.30ac03c4b202@nixpkgs.nixlore.dev>
In-Reply-To: <531779@nixpkgs.nixlore.dev>
References: <531779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531779/commits/30ac03c4b20278f6b2d2d2b6ee4b1323baa3acd6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as https://hydra.nixos.org/build/329484354:

```
Invalid argument: --enable-stubs
```
---
 pkgs/by-name/sc/scid/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scid/package.nix b/pkgs/by-name/sc/scid/package.nix
index c093366bf294..2b7a4a21c8f1 100644
--- a/pkgs/by-name/sc/scid/package.nix
+++ b/pkgs/by-name/sc/scid/package.nix
@@ -35,6 +35,8 @@ tcl.mkTclDerivation rec {
     zlib
   ];
 
+  addTclConfigureFlags = false;
+
   configureFlags = [
     "BINDIR=$(out)/bin"
     "SHAREDIR=$(out)/share"
