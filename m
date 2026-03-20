From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: remove qmake workaround since #493988 has landed on master
Date: Fri, 20 Mar 2026 11:41:05 +0000
Message-ID: <501603.patch.9ae1fe8491a1@nixpkgs.nixlore.dev>
In-Reply-To: <501603@nixpkgs.nixlore.dev>
References: <501603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501603/commits/9ae1fe8491a1ca8f79bf3e4246e587eb6f8b6c19
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 0f54ac6ce4e3..459863dbeb30 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -186,9 +186,6 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    # Work around #493843 until #493988 lands on master.
-    export QMAKE="${qt6.qtbase}/bin/qmake"
-
     python setup.py install --root=$out \
       --prefix=$out \
       --libdir=$out/lib \
