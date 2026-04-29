From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.nvidia_x11.persistenced: fix cross-compilation
Date: Wed, 29 Apr 2026 12:50:58 +0000
Message-ID: <514725.patch.b3408269f841@nixpkgs.nixlore.dev>
In-Reply-To: <514725@nixpkgs.nixlore.dev>
References: <514725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514725/commits/b3408269f841f66e998907a2de45c2d6e083bd53
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 3ec79049bd14..556e53f937af 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -4,6 +4,7 @@ nvidia_x11: sha256:
   stdenv,
   lib,
   fetchFromGitHub,
+  buildPackages,
   m4,
   pkg-config,
   addDriverRunpath,
@@ -26,6 +27,8 @@ stdenv.mkDerivation {
     NIX_LDFLAGS = toString [ "-ltirpc" ];
   };
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
     m4
     pkg-config
@@ -36,7 +39,12 @@ stdenv.mkDerivation {
     libtirpc
   ];
 
-  makeFlags = [ "DATE=true" ];
+  makeFlags = [
+    "DATE=true"
+    "DO_STRIP="
+    "HOST_CC=\$(CC_FOR_BUILD)"
+    "HOST_LD=\$(LD_FOR_BUILD)"
+  ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
