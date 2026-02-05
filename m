From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] stage0-posix: Patch bootstrap sources for AArch64
Date: Thu, 05 Feb 2026 19:39:51 +0000
Message-ID: <487398.patch.f5d3683e6c9c@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/f5d3683e6c9c8a16eedbf3bdc1e6b5d4f85535dd
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minimal-bootstrap/stage0-posix/bootstrap-sources.nix   | 2 +-
 .../stage0-posix/make-bootstrap-sources.nix                | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
index 87f4cced81e3..6185ed5d1fc7 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
@@ -7,7 +7,7 @@ rec {
   version = "1.9.1";
   rev = "Release_${version}";
   outputHashAlgo = "sha256";
-  outputHash = "sha256-UNoyb2teqH26VM7YoOcazyqZ0AlDae045aWc31ZHFdw=";
+  outputHash = "sha256-VYsEnYMo6TTetrY07BiqBpPw+AA/yrx2Muj7oSF5/dg=";
 
   /*
     Since `make-minimal-bootstrap-sources` requires nixpkgs and nix it
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
index 89c6ca17e3f3..3fa825e535d4 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
@@ -28,6 +28,7 @@ fetchFromGitHub {
   repo = "stage0-posix";
   sha256 = expected.outputHash;
   fetchSubmodules = true;
+  deepClone = true;
   postFetch = ''
     # Seed binaries will be fetched separately
     echo "Removing seed binaries"
@@ -40,6 +41,12 @@ fetchFromGitHub {
       $out/M2-Planet/M2libc \
       $out/mescc-tools/M2libc \
       $out/mescc-tools-extra/M2libc
+
+    echo "Removing Git history"
+    rm -rf $out/.git $out/*.git
+
+    echo "Patching mescc-tools for aarch64-mes support"
+    sed -i 's/if\(\(Architecture == RISCV32/if((Architecture == AARM64) || (Architecture == RISCV32/' $out/mescc-tools/hex2.c
   '';
 
   meta = {
