From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberasurecode: fix manpages install
Date: Sat, 15 Nov 2025 14:57:07 +0000
Message-ID: <461941.patch.1f41c7ec5e0c@nixpkgs.nixlore.dev>
In-Reply-To: <461941@nixpkgs.nixlore.dev>
References: <461941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461941/commits/1f41c7ec5e0c9f18ec69d5f476cffc66d1e34f8d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/313371233:

    ERROR: installManPage: installManPage: path missing manpage section suffix: doc/man/man3/noname

ZHF: #457852
---
 pkgs/by-name/li/liberasurecode/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liberasurecode/package.nix b/pkgs/by-name/li/liberasurecode/package.nix
index a14112705e8c..015860099113 100644
--- a/pkgs/by-name/li/liberasurecode/package.nix
+++ b/pkgs/by-name/li/liberasurecode/package.nix
@@ -50,7 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # remove useless man pages about directories
     rm doc/man/man*/_*
-    installManPage doc/man/man*/*
+    # avoid installing doc/man/man3/noname
+    installManPage doc/man/man*/*.*
 
     moveToOutput share/liberasurecode/ $doc
   '';
