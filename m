From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calibre: fix build until #472656 lands on master
Date: Thu, 26 Feb 2026 20:47:22 +0000
Message-ID: <494483.patch.0431d32b1175@nixpkgs.nixlore.dev>
In-Reply-To: <494483@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483/commits/0431d32b1175dae6f471d9cea3c9fc664d9fe25d
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies a workaround suggested by @wrvsrv. Unfortunately, the
correct fix (#472656) requires a mass rebuild so it'll take a while to
pass through staging.

fixes #493843
---
 pkgs/by-name/ca/calibre/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 3da071d9b4d6..0f5c8dead6cc 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -184,6 +184,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    # Work around #493843 until #493988 lands on master.
+    export QMAKE="${qt6.qtbase}/bin/qmake"
+
     python setup.py install --root=$out \
       --prefix=$out \
       --libdir=$out/lib \
