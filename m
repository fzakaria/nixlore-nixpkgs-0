From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spirv-llvm-translator: Add BE to badPlatforms
Date: Wed, 29 Oct 2025 22:42:54 +0000
Message-ID: <456839.patch.9aac547773df@nixpkgs.nixlore.dev>
In-Reply-To: <456839@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839/commits/9aac547773df739b4c731780f73a118724dfdd59
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See comments for details.
---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 4fa49a4db564..75ca338d8482 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -116,6 +116,10 @@ stdenv.mkDerivation {
     mainProgram = "llvm-spirv";
     license = lib.licenses.ncsa;
     platforms = lib.platforms.unix;
+    # Issues with endianness handling outside of LE, in this + SPIRV-Tools + glslang
+    # https://github.com/KhronosGroup/SPIRV-Tools/issues/5595
+    # https://github.com/KhronosGroup/SPIRV-LLVM-Translator/issues/2397
+    badPlatforms = lib.platforms.bigEndian;
     maintainers = with lib.maintainers; [ gloaming ];
     broken = !(versions ? ${llvmMajor});
   };
