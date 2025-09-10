From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spirv-llvm-translator: unmark broken for LLVM 21
Date: Wed, 10 Sep 2025 15:58:13 +0000
Message-ID: <441808.patch.14181d999fd1@nixpkgs.nixlore.dev>
In-Reply-To: <441808@nixpkgs.nixlore.dev>
References: <441808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441808/commits/14181d999fd187bba034680a1e871544715b3bd9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 603c99035382..7fab99fbb4b6 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -133,13 +133,5 @@ stdenv.mkDerivation {
     license = licenses.ncsa;
     platforms = platforms.unix;
     maintainers = with maintainers; [ gloaming ];
-
-    # For the LLVM 21 build some commits to spirv-headers
-    # are required that didn't make it into the final release of 1.4.321
-    # For example: 9e3836d Add SPV_INTEL_function_variants
-    # Once spirv-headers are released again and updated on nixpkgs,
-    # this will switch over to the nixpkgs version and should no
-    # longer be broken.
-    broken = llvmMajor == "21" && lib.versionOlder spirv-headers.version "1.4.322";
   };
 }
