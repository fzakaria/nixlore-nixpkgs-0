From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdb: fix build without Python
Date: Mon, 23 Nov 2026 20:08:58 +0000
Message-ID: <592242.patch.a4edd54cf905@nixpkgs.nixlore.dev>
In-Reply-To: <592242@nixpkgs.nixlore.dev>
References: <592242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592242/commits/a4edd54cf9055c02697c9a4aaa82b2464fc0464f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we try to call a python3 that is not present.
This happens for example when cross compiling.
---
 pkgs/by-name/gd/gdb/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 592afe0fe227..5766fac7a9eb 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -196,7 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Remove Info files already provided by Binutils and other packages.
     rm -v $out/share/info/bfd.info
-
+  ''
+  + optionalString pythonSupport ''
     # Make sure pyc files are generated before fixup
     python3 -m compileall $out/share/gdb/python/gdb
   '';
