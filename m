From: "Patryk Sondej" <patryk.sondej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zig: fix performance issue
Date: Sun, 09 Nov 2025 23:41:07 +0000
Message-ID: <460192.patch.a35e308a57ba@nixpkgs.nixlore.dev>
In-Reply-To: <460192@nixpkgs.nixlore.dev>
References: <460192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460192/commits/a35e308a57baa9b433138d5248e9cd57fa7f87f8
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/bintools.nix | 4 +---
 pkgs/development/compilers/zig/cc.nix       | 4 +---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/zig/bintools.nix b/pkgs/development/compilers/zig/bintools.nix
index c14817cbb375..de2f0343ca45 100644
--- a/pkgs/development/compilers/zig/bintools.nix
+++ b/pkgs/development/compilers/zig/bintools.nix
@@ -4,7 +4,6 @@
   zig,
   runCommand,
   makeWrapper,
-  coreutils,
 }:
 let
   targetPrefix = lib.optionalString (
@@ -30,8 +29,7 @@ runCommand "zig-bintools-${zig.version}"
     for tool in ar objcopy ranlib ld.lld; do
       makeWrapper "$zig/bin/zig" "$out/bin/$tool" \
         --add-flags "$tool" \
-        --suffix PATH : "${lib.makeBinPath [ coreutils ]}" \
-        --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
+        --run "export ZIG_GLOBAL_CACHE_DIR=\$TMPDIR/zig-cache"
     done
 
     ln -s $out/bin/ld.lld $out/bin/ld
diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
index f2716d395e69..1768d17542cd 100644
--- a/pkgs/development/compilers/zig/cc.nix
+++ b/pkgs/development/compilers/zig/cc.nix
@@ -4,7 +4,6 @@
   zig,
   stdenv,
   makeWrapper,
-  coreutils,
 }:
 let
   targetPrefix = lib.optionalString (
@@ -34,8 +33,7 @@ runCommand "zig-cc-${zig.version}"
     for tool in cc c++ ld.lld; do
       makeWrapper "$zig/bin/zig" "$out/bin/$tool" \
         --add-flags "$tool" \
-        --suffix PATH : "${lib.makeBinPath [ coreutils ]}" \
-        --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
+        --run "export ZIG_GLOBAL_CACHE_DIR=\$TMPDIR/zig-cache"
     done
 
     ln -s $out/bin/c++ $out/bin/clang++
