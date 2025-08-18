From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] tracee: unpin LLVM
Date: Mon, 18 Aug 2025 05:48:18 +0000
Message-ID: <434642.patch.0eebff6cbf28@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/0eebff6cbf2815797aaf9cec0a91e7b8818b419a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracee/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tracee/package.nix b/pkgs/by-name/tr/tracee/package.nix
index 96157a06f1e7..078ea2874ace 100644
--- a/pkgs/by-name/tr/tracee/package.nix
+++ b/pkgs/by-name/tr/tracee/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
 
-  clang_14,
+  clang,
   pkg-config,
 
   elfutils,
@@ -37,10 +37,13 @@ buildGoModule rec {
 
   enableParallelBuilding = true;
   # needed to build bpf libs
-  hardeningDisable = [ "stackprotector" ];
+  hardeningDisable = [
+    "stackprotector"
+    "zerocallusedregs"
+  ];
 
   nativeBuildInputs = [
-    clang_14
+    clang
     pkg-config
   ];
   buildInputs = [
