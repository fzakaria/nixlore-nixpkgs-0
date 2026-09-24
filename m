From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.lix_2_94.lix: backport patch to always include sys/syscall.h
Date: Thu, 24 Sep 2026 17:23:33 +0000
Message-ID: <566583.patch.b33695fa51a1@nixpkgs.nixlore.dev>
In-Reply-To: <566583@nixpkgs.nixlore.dev>
References: <566583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566583/commits/b33695fa51a160a2c3dbd3e9a156b582503043b6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing build logs: https://hydra.nixos.org/build/346618614/log
---
 pkgs/tools/package-management/lix/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 6e3ea64c0b22..0b839fc542ac 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -48,6 +48,13 @@ let
     url = "https://git.lix.systems/lix-project/lix/commit/c6d22874d6dffc9646279601ad546c1d78d9a409.patch";
     hash = "sha256-V6Q9XFsdla/OPwGPvAkb8mBisdfQbkaNKqpCfL3Tk4U=";
   };
+
+  lixSyscallhPatch = fetchpatch {
+    name = "lix-libutil-always-include-sys-syscallh.patch";
+    url = "https://git.lix.systems/lix-project/lix/commit/570f5b8d1f7ad4e3146dd307a223e8a6993ddcc5.patch";
+    hash = "sha256-7fs1D50XhUIQj09VNPsWRLobSwWpr3s7u4qexQFK1lw=";
+  };
+
   makeLixScope =
     {
       attrName,
@@ -208,6 +215,7 @@ lib.makeExtensible (
 
         patches = [
           lixMdbookPatch
+          lixSyscallhPatch
         ];
       };
     };
