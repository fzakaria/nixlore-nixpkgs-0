From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.opensnitch-ebpf: fix build with kernel >= 7.2
Date: Wed, 19 Aug 2026 01:17:57 +0000
Message-ID: <554144.patch.b504735d7a12@nixpkgs.nixlore.dev>
In-Reply-To: <554144@nixpkgs.nixlore.dev>
References: <554144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554144/commits/b504735d7a122be4f3fb2927f8f38b75593c62d6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/opensnitch-ebpf/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
index 663d00ea3a83..42f214f9ea13 100644
--- a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
+++ b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
@@ -42,10 +42,14 @@ stdenv.mkDerivation rec {
     libllvm
   ];
 
-  # We set -fno-stack-protector here to work around a clang regression.
-  # This is fine - bpf programs do not use stack protectors
-  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=opensnitch-ebpf-module&id=984b952a784eb701f691dd9f2d45dfeb8d15053b
-  env.NIX_CFLAGS_COMPILE = "-fno-stack-protector";
+  env.NIX_CFLAGS_COMPILE =
+    # We set -fno-stack-protector here to work around a clang regression.
+    # This is fine - bpf programs do not use stack protectors
+    # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=opensnitch-ebpf-module&id=984b952a784eb701f691dd9f2d45dfeb8d15053b
+    "-fno-stack-protector"
+    # clang doesn't set this, so we have to
+    # only relevant after 7.2 due to changes in https://github.com/torvalds/linux/commit/aef4dfa790b22d8052cfb78044eadbe03c876c39
+    + lib.optionalString (lib.versionAtLeast kernel.version "7.2") " -DCC_USING_FENTRY";
 
   env.KERNEL_VER = kernel.modDirVersion;
   env.KERNEL_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/source";
