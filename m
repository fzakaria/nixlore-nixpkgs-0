From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] gcc: fix cross-win32 build of libstdc++
Date: Tue, 30 Sep 2025 21:31:00 +0000
Message-ID: <447586.patch.0db0ac301a44@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/0db0ac301a44d8230ef8a7845fd8a2e37cf29bdb
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/patches/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 92a7addecc2b..619b3a922f31 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -224,6 +224,12 @@ in
   .${majorVersion} or [ ]
 )
 
+++ optional (targetPlatform.isWindows || targetPlatform.isCygwin) (fetchpatch {
+  name = "libstdc-fix-compilation-in-freestanding-win32.patch";
+  url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-2-corngood@gmail.com/raw";
+  hash = "sha256-+EYW9lG8CviVX7RyNHp+iX+8BRHUjt5b07k940khbbY=";
+})
+
 ++ optionals targetPlatform.isCygwin [
   (fetchpatch {
     name = "cygwin-fix-compilation-with-inhibit_libc.patch";
