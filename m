From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] criu: add patch to prevent build failures with newer glibc
Date: Sat, 30 May 2026 19:47:34 +0000
Message-ID: <526097.patch.bb538ea125c6@nixpkgs.nixlore.dev>
In-Reply-To: <526097@nixpkgs.nixlore.dev>
References: <526097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526097/commits/bb538ea125c6a3a9d157daeae1671b821b9c3c8f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In file included from criu/pie/parasite.c:10:
criu/include/linux/rseq.h:33:1: error: conflicting redefinition of enum 'enum rseq_flags'
   33 | };
      | ^
criu/include/linux/rseq.h:39:1: error: conflicting redefinition of enum 'enum rseq_cs_flags_bit'
   39 | };
      | ^
criu/include/linux/rseq.h:45:1: error: conflicting redefinition of enum 'enum rseq_cs_flags'
   45 | };
      | ^
cc1: note: unrecognized command-line option '-Wno-unknown-warning-option' may have been intended to silence earlier diagnostics
make[2]: *** [/build/criu-4.1.1-source/scripts/nmk/scripts/build.mk:119: criu/pie/parasite.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [criu/Makefile:59: pie] Error 2
make: *** [Makefile:276: criu] Error 2

See https://github.com/checkpoint-restore/criu/pull/2920
---
 pkgs/by-name/cr/criu/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cr/criu/package.nix b/pkgs/by-name/cr/criu/package.nix
index e07949b6b5a4..ddf9248caa43 100644
--- a/pkgs/by-name/cr/criu/package.nix
+++ b/pkgs/by-name/cr/criu/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   protobuf,
   protobufc,
   asciidoc,
@@ -38,6 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SfpJskXX7r3jbAwgZl2qpa7j1M4i8/sV6rlAWiUEoQs=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "conflicting-redefinition-of-rseq-enums.patch";
+      url = "https://github.com/checkpoint-restore/criu/commit/3f3acc3200a23140abaa32a2017ae159d3c2d02c.patch?full_index=1";
+      hash = "sha256-J8n4TjqjzJLLULnpJdR/6YWa/8moFQMn+wNo4a0otgE=";
+    })
+  ];
+
   enableParallelBuilding = true;
   depsBuildBuild = [
     protobufc
