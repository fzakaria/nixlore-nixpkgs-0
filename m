From: "Patryk Sondej" <patryk.sondej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig: remove unneeded `dynamic-linker` option
Date: Sun, 09 Nov 2025 23:41:08 +0000
Message-ID: <460192.patch.fcafa714086b@nixpkgs.nixlore.dev>
In-Reply-To: <460192@nixpkgs.nixlore.dev>
References: <460192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460192/commits/fcafa714086bdf52bfdca5f66906001c7775d911
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/passthru.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/zig/passthru.nix b/pkgs/development/compilers/zig/passthru.nix
index 802d53c16178..439df42d31d5 100644
--- a/pkgs/development/compilers/zig/passthru.nix
+++ b/pkgs/development/compilers/zig/passthru.nix
@@ -22,10 +22,7 @@
     nixSupport.cc-cflags = [
       "-target"
       "${stdenv.targetPlatform.system}-${stdenv.targetPlatform.parsed.abi.name}"
-    ]
-    ++ lib.optional (
-      stdenv.targetPlatform.isLinux && !(stdenv.targetPlatform.isStatic or false)
-    ) "-Wl,-dynamic-linker=${targetPackages.stdenv.cc.bintools.dynamicLinker}";
+    ];
   };
 
   stdenv = overrideCC stdenv zig.cc;
