From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: add upstream patches for gcc 16
Date: Tue, 07 Jul 2026 03:33:17 +0000
Message-ID: <539136.patch.3b58f40f690a@nixpkgs.nixlore.dev>
In-Reply-To: <539136@nixpkgs.nixlore.dev>
References: <539136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539136/commits/3b58f40f690a77aca370cd42dc9f2d1569b9c166
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc 16 emits more warnings than previous versions for unused attributes
and variables, which are made into build failures by the use of -Werror
in ipxe. these warnings were fixed upstream (on may 1, the day after gcc
16's release!) so we fetch the relevant patches until they make it into
a release.
---
 pkgs/by-name/ip/ipxe/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 2b1b5de07650..c5ba8007293c 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   buildPackages,
   mtools,
@@ -105,6 +106,31 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-O7jUpnP+wa9zBIEqYa7FQ9Zo1Ii1oVH10nlk+c4iHwg=";
   };
 
+  patches = [
+    # GCC 16 gains stronger analysis for unused variables and emits a warning
+    # (made fatal by -Werror), so the usage of this variable is made
+    # unconditional.
+    (fetchpatch {
+      name = "w89c840-unused-variable.patch";
+      url = "https://github.com/ipxe/ipxe/commit/2d28657ef63217b9a1774605267d84f89d751441.patch";
+      hash = "sha256-p1r1iDOJbss458LlmfpuIkk+6VqthDl0mcK/EfcCqS4=";
+    })
+
+    # GCC 16 adds a warning (made fatal by -Werror) for attributes that do not
+    # apply. Since the regparm attribute only applies for i386, it is dropped
+    # for x86_64.
+    (fetchpatch {
+      name = "x86_64-drop-regparm-attribute.patch";
+      url = "https://github.com/ipxe/ipxe/commit/c18d0a23b634ae001ea877020c0236bfca1468e5.patch";
+      hash = "sha256-spEIdyw30zYiYmhnvYQEVUrr/uMnFqJO/yLWnPb+QMc=";
+    })
+    (fetchpatch {
+      name = "librm-regparm-attribute-only-for-i386.patch";
+      url = "https://github.com/ipxe/ipxe/commit/be35d67a029485f461ce83cbeda15056a52cb069.patch";
+      hash = "sha256-ki6gUPC6njGvu27RsD3f1L0m82NOKj9es0/o0jXCpqk=";
+    })
+  ];
+
   enableParallelBuilding = true;
   strictDeps = true;
 
