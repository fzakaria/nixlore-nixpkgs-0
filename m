From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krep: set HAS_AVX512=0 and HAS_AVX2=0 so package works on zen3
Date: Tue, 10 Feb 2026 16:46:03 +0000
Message-ID: <489138.patch.d6f59f868674@nixpkgs.nixlore.dev>
In-Reply-To: <489138@nixpkgs.nixlore.dev>
References: <489138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489138/commits/d6f59f86867450e7d275001709d2cbb611a6aa4c
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krep/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/kr/krep/package.nix b/pkgs/by-name/kr/krep/package.nix
index 40c29a0d7951..ce6e7d64e7ea 100644
--- a/pkgs/by-name/kr/krep/package.nix
+++ b/pkgs/by-name/kr/krep/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
     "ENABLE_ARCH_DETECTION=0"
+    "HAS_AVX512=0"
+    "HAS_AVX2=0"
   ];
 
   installFlags = [
