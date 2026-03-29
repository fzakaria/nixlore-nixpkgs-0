From: "Giacomo" <giacomogiorgianni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update package.nix
Date: Sun, 29 Mar 2026 18:14:18 +0000
Message-ID: <504771.patch.c8ed239c0c8a@nixpkgs.nixlore.dev>
In-Reply-To: <504771@nixpkgs.nixlore.dev>
References: <504771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504771/commits/c8ed239c0c8a0d38e711b1ee7d281275a78865aa
X-GitHub-Login: mrbitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not found unzip.h
---
 .../by-name/co/cortex-command-community-project/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
index 80198390624b..8d0fb953512e 100644
--- a/pkgs/by-name/co/cortex-command-community-project/package.nix
+++ b/pkgs/by-name/co/cortex-command-community-project/package.nix
@@ -38,6 +38,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+      # bug's not found unzip.h
+    substituteInPlace ./Source/System/System.cpp \
+      --replace-fail '#include "unzip.h"' '#include "minizip/unzip.h"'
+   '';
+
   postFixup = ''
     patchelf --set-rpath ${lib.makeLibraryPath [ libpulseaudio ]} $out/lib/CortexCommand/libfmod.so*
   '';
