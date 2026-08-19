From: "Silvestre Zabala" <silvestre.zabala@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginkgo: 2.28.1 -> 2.32.1
Date: Wed, 19 Aug 2026 15:33:46 +0000
Message-ID: <554343.patch.ea3568b60407@nixpkgs.nixlore.dev>
In-Reply-To: <554343@nixpkgs.nixlore.dev>
References: <554343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554343/commits/ea3568b6040755ef722177e1e9c7c495711536e5
X-GitHub-Login: silvestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the Go 1.26 ArtifactDir() patch: onsi/ginkgo#1648 was merged
upstream and ships in 2.28.2 onwards, so the patch no longer applies.

https://github.com/onsi/ginkgo/blob/master/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-4-8)
---
 pkgs/by-name/gi/ginkgo/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gi/ginkgo/package.nix b/pkgs/by-name/gi/ginkgo/package.nix
index 2cd51b4461fa..98660bd1c916 100644
--- a/pkgs/by-name/gi/ginkgo/package.nix
+++ b/pkgs/by-name/gi/ginkgo/package.nix
@@ -2,31 +2,22 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   testers,
   ginkgo,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "ginkgo";
-  version = "2.28.1";
+  version = "2.32.1";
 
   src = fetchFromGitHub {
     owner = "onsi";
     repo = "ginkgo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-mevZN35RUpaPmAYw3lfmzvdT2H+yucD8g3/bX9Rl00s=";
+    sha256 = "sha256-mXfY+txLg8z+DxPfB8D0SqZMTXNJrDBhPcSVTirkgxg=";
   };
-  vendorHash = "sha256-I3n1FPINb/nhi4QUzRFEspn7REN1dQEPg8Bhb3PemQU=";
+  vendorHash = "sha256-lj8b9f5q9hbPML7uLca74lTCadNOCtGIDmvP+CUwJx4=";
 
-  patches = [
-    # Add ArtifactDir() to support Go 1.26 testing.TB interface
-    # https://github.com/onsi/ginkgo/pull/1648
-    (fetchpatch {
-      url = "https://github.com/onsi/ginkgo/pull/1648.patch";
-      hash = "sha256-O8YWPAvf0ukPWSTm6+YKnV/L+qSL0RCoBswmiQVXOKI=";
-    })
-  ];
   # integration tests expect more file changes
   # types tests are missing CodeLocation
   excludedPackages = [
