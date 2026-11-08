From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criu: 4.1.1 -> 4.3
Date: Sun, 08 Nov 2026 20:01:35 +0000
Message-ID: <585080.patch.d13e0b9a730a@nixpkgs.nixlore.dev>
In-Reply-To: <585080@nixpkgs.nixlore.dev>
References: <585080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585080/commits/d13e0b9a730a279bdc55f69cd7cfef2c5097d088
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/checkpoint-restore/criu/releases/tag/v4.3
https://github.com/checkpoint-restore/criu/releases/tag/v4.2.2
https://github.com/checkpoint-restore/criu/releases/tag/v4.2.1
https://github.com/checkpoint-restore/criu/releases/tag/v4.2
---
 pkgs/by-name/cr/criu/package.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/cr/criu/package.nix b/pkgs/by-name/cr/criu/package.nix
index f4e0b527fd66..57231ec6164a 100644
--- a/pkgs/by-name/cr/criu/package.nix
+++ b/pkgs/by-name/cr/criu/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   protobuf,
   protobufc,
   asciidoc,
@@ -30,29 +29,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "criu";
-  version = "4.1.1";
+  version = "4.3";
 
   src = fetchFromGitHub {
     owner = "checkpoint-restore";
     repo = "criu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SfpJskXX7r3jbAwgZl2qpa7j1M4i8/sV6rlAWiUEoQs=";
+    hash = "sha256-+wh5rAgp0TmYxSCL9UPrTwVCLMUEogRn8cTaiNJeH28=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "conflicting-redefinition-of-rseq-enums.patch";
-      url = "https://github.com/checkpoint-restore/criu/commit/3f3acc3200a23140abaa32a2017ae159d3c2d02c.patch?full_index=1";
-      hash = "sha256-J8n4TjqjzJLLULnpJdR/6YWa/8moFQMn+wNo4a0otgE=";
-    })
-
-    # fix build w/ glibc-2.44
-    (fetchpatch2 {
-      url = "https://github.com/checkpoint-restore/criu/commit/a810faba33f43d61372741ed196eafd485546f83.patch?full_index=1";
-      hash = "sha256-UHSSC3qI6dvtUAiXNnKXTtuXZYGE0SXpUnQ917SXFaU=";
-    })
-  ];
-
   enableParallelBuilding = true;
   depsBuildBuild = [
     protobufc
@@ -96,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "-m custom.xsl" "-m custom.xsl --skip-validation -x ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
     substituteInPlace ./Makefile \
       --replace-fail "head-name := \$(shell git tag -l v\$(CRIU_VERSION))" "head-name = ${finalAttrs.version}.0"
+    substituteInPlace ./images/Makefile \
+      --replace-fail '--proto_path=/usr/include' '--proto_path=${lib.getDev protobuf}/include'
     ln -sf ${protobuf}/include/google/protobuf/descriptor.proto ./images/google/protobuf/descriptor.proto
   '';
 
