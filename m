From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/77] jbig2dec: fix CVE-2026-38076
Date: Fri, 28 Aug 2026 18:20:47 +0000
Message-ID: <557463.patch.2fa3bfecf915@nixpkgs.nixlore.dev>
In-Reply-To: <557463@nixpkgs.nixlore.dev>
References: <557463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557463/commits/2fa3bfecf915eb9ad02c0160b885e67204b9e4c5
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream validation for oversized IAID symbol-code lengths.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit c98d4a91a1df111f427ad8e1159f7cade729fc00)
---
 pkgs/by-name/jb/jbig2dec/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/jb/jbig2dec/package.nix b/pkgs/by-name/jb/jbig2dec/package.nix
index 334cd5a59c2f..7ccc8cc7f9b3 100644
--- a/pkgs/by-name/jb/jbig2dec/package.nix
+++ b/pkgs/by-name/jb/jbig2dec/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   python3,
   autoconf,
   automake,
@@ -17,6 +18,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qXBTaaZjOrpTJpNFDsgCxWI5fhuCRmLegJ7ekvZ6/yE=";
   };
 
+  # Remove with the first release containing cc37d0931aa71582f7128736a068c92cd8712d9b.
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-38076.patch";
+      url = "https://github.com/ArtifexSoftware/jbig2dec/commit/cc37d0931aa71582f7128736a068c92cd8712d9b.patch";
+      hash = "sha256-NdmE3xT5M6Ini6FJcKqCJmJkBTFnnq66/YV3Ky5PVNM=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs test_jbig2dec.py
   '';
