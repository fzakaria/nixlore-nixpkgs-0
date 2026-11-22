From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] translatelocally: fix build with gcc 16
Date: Sun, 22 Nov 2026 20:50:33 +0000
Message-ID: <591840.patch.d588af8916cc@nixpkgs.nixlore.dev>
In-Reply-To: <591840@nixpkgs.nixlore.dev>
References: <591840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591840/commits/d588af8916cc364f4522c87ad258b733379465cc
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/tr/translatelocally/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tr/translatelocally/package.nix b/pkgs/by-name/tr/translatelocally/package.nix
index 46cc3969873c..03f0346a11f0 100644
--- a/pkgs/by-name/tr/translatelocally/package.nix
+++ b/pkgs/by-name/tr/translatelocally/package.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 3.1 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
+  # GCC 16 warns on code from its own speculative devirtualization; marian builds with -Werror
+  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds";
+
   # https://github.com/XapaJIaMnu/translateLocally/blob/81ed8b9/.github/workflows/build.yml#L330
   postConfigure = lib.optionalString stdenv.hostPlatform.isAarch64 ''
     bash ../cmake/fix_ruy_build.sh .. .
