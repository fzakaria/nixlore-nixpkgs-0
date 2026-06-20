From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] gcc: Add symlink hack for libx32
Date: Sat, 20 Jun 2026 14:27:16 +0000
Message-ID: <533626.patch.32ba9b75fe60@nixpkgs.nixlore.dev>
In-Reply-To: <533626@nixpkgs.nixlore.dev>
References: <533626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533626/commits/32ba9b75fe60a4ecd55256393f230a7840460c2a
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x32 library directory is libx32, add those if targeting x32
---
 pkgs/development/compilers/gcc/common/builder.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index e1e8a96ea8a3..6e76939a59d8 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -272,12 +272,18 @@ originalAttrs:
           makeCompatibilitySymlink lib lib32
           makeCompatibilitySymlink lib lib64
         ''
+      + lib.optionalString stdenv.targetPlatform.isX32 ''
+        makeCompatibilitySymlink lib libx32
+      ''
       +
         # This will redirect $output/$targetConfig/lib{,32,64} to $output/$targetConfig/lib.
         lib.optionalString isCross ''
           makeCompatibilitySymlink lib $targetConfig/lib32
           makeCompatibilitySymlink lib $targetConfig/lib64
-        '';
+        ''
+      + lib.optionalString stdenv.targetPlatform.isX32 ''
+        makeCompatibilitySymlink lib $targetConfig/libx32
+      '';
 
     postInstall =
       # SH installs libraries into a multilib subdirectory (e.g. lib/!m4/)
