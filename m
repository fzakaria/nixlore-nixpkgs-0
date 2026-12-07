From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bpftools: drop kernel <5.20 code paths
Date: Mon, 07 Dec 2026 07:00:23 +0000
Message-ID: <598638.patch.1be8a82d11ec@nixpkgs.nixlore.dev>
In-Reply-To: <598638@nixpkgs.nixlore.dev>
References: <598638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598638/commits/1be8a82d11ec1bedf4556e708c55b7f437aa4ccd
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the oldest kernel series in nixpkgs is 6.1, so this is obsolete.
---
 pkgs/by-name/bp/bpftools/package.nix | 29 ++++++++--------------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index ea8d3e8ea331..42bfc297719b 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -4,9 +4,7 @@
   linuxHeaders,
   buildPackages,
   libopcodes,
-  libopcodes_2_38,
   libbfd,
-  libbfd_2_38,
   elfutils,
   openssl,
   readline,
@@ -40,25 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     flex
   ];
-  buildInputs =
-    (
-      if (lib.versionAtLeast finalAttrs.version "5.20") then
-        [
-          libopcodes
-          libbfd
-        ]
-      else
-        [
-          libopcodes_2_38
-          libbfd_2_38
-        ]
-    )
-    ++ [
-      elfutils
-      zlib
-      openssl
-      readline
-    ];
+  buildInputs = [
+    libopcodes
+    libbfd
+    elfutils
+    zlib
+    openssl
+    readline
+  ];
 
   preConfigure = ''
     patchShebangs scripts/bpf_doc.py
