From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xen: 4.20.4 -> 4.20.5
Date: Sat, 05 Dec 2026 11:09:40 +0000
Message-ID: <597889.patch.cd0949c100da@nixpkgs.nixlore.dev>
In-Reply-To: <597889@nixpkgs.nixlore.dev>
References: <597889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597889/commits/cd0949c100dac8a62f776e18ad649d8c26ef3320
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: NixOS 26.05 has never updated to Xen 4.22, so we follow the 4.20 branch
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 76 +--------------------------------
 1 file changed, 2 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index e78e74470c6c..031789e968e9 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -173,7 +173,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xen";
-  version = "4.20.4";
+  version = "4.20.5";
 
   # This attribute can be overriden to correct the file paths in
   # `passthru` when building an unstable Xen.
@@ -185,73 +185,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-makefile-efi-output-directory.patch
 
     (replaceVars ./0002-scripts-external-executable-calls.patch scriptDeps)
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa509.patch";
-      hash = "sha256-Ive95ewRsPe/Oq2NpqkcgXwKAi8pKJAF4eGQ9IkgM9A=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa510.patch";
-      hash = "sha256-RxCN2TMqeXVjHZhqxLvhWE40vUkD52RDYNyd9+6K9mA=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa511-4.20.patch";
-      hash = "sha256-rQTQ0UmDKo5Oi8THUHfb8W6/1OY2S3VEowmJf7Tb+1o=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa512-1.patch";
-      hash = "sha256-Xky7ddRSd1d+Y/voEmsyiyMsU7NX/WM2/yOviaLv5gU=";
-    })
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa512-2.patch";
-      hash = "sha256-4LgqC1F22kFjiVWgiSb1hZazbBF2Fziiif0Scv+ynho=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa515.patch";
-      hash = "sha256-p4/eNfnR/KL1QZ+6Ml4eWyMibXr1DEcBzhQ6XrKVVhM=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa516.patch";
-      hash = "sha256-k+3i0akBvIDz6EnEaas+tzzVFAD9/SAOpjBFA6WnDcA=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa517.patch";
-      hash = "sha256-3IyzQwK3+rM0BulhaAUBQCceLp/AuiXZSKMHaCkeMy8=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa518-4.20.patch";
-      hash = "sha256-8rWeuMwn7Nk7Q8yXCRNIp5CJCS/e5kZBpKQkkz6ETwM=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa519-4.20-1.patch";
-      hash = "sha256-jA/K+J7tSFDjsYDF3TZQ0AZTYHcRHZkGufpoeuX07Qc=";
-    })
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa519-4.20-2.patch";
-      hash = "sha256-iLZodjt353ZaPjrGvkOhjHtAJXuCAX79SEa3ibwNTpg=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa520.patch";
-      hash = "sha256-E2m+OOm7slNFV8t6Yhvbfn7FtBRE63GkCXMImQkDpnc=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa523-1.patch";
-      hash = "sha256-/qCwbfdTPceZHReFDgLTuj5maaMk+N3gv/gADnv34ag=";
-    })
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa523-2.patch";
-      hash = "sha256-3b93RK4inVHFTVZjc5f1KSIbxpiPJah3MQ93wXSeVsM=";
-    })
   ]
   ++ optionals (versionOlder finalAttrs.version "4.21") [
     # Patch `libxl` to search for `qemu-system-i386` properly.
@@ -273,7 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xen-project";
     repo = "xen";
     tag = "RELEASE-${finalAttrs.version}";
-    hash = "sha256-dO9Y7W6NIVbXwWdlnQawpmV6MtemczwgbZdi9gGu190=";
+    hash = "sha256-60QPQUc6wrusu8KzPb/6+JyMDpptr4K6pJt/VDTgcWs=";
   };
 
   strictDeps = true;
@@ -356,11 +289,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=maybe-uninitialized"
-    "-Wno-error=array-bounds"
-  ];
-
   dontUseCmakeConfigure = true;
 
   # Remove in-tree QEMU sources, we don't need them in any circumstance.
