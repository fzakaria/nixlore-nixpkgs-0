From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: fix arbitrary file read in export api
Date: Thu, 16 Oct 2025 10:59:21 +0000
Message-ID: <452552.patch.5cb435148bfe@nixpkgs.nixlore.dev>
In-Reply-To: <452552@nixpkgs.nixlore.dev>
References: <452552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452552/commits/5cb435148bfee2cf5d5743a2599429e40c74b455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate/security/advisories/GHSA-8gv4-5jr9-v96j

Fixes: CVE-2025-62382
---
 pkgs/by-name/fr/frigate/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 1ba1470bdadf..5f6306cf115c 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   python312,
   fetchFromGitHub,
+  fetchpatch,
   fetchurl,
   rocmPackages,
   sqlite-vec,
@@ -62,7 +63,15 @@ python.pkgs.buildPythonApplication rec {
 
   inherit src;
 
-  patches = [ ./constants.patch ];
+  patches = [
+    ./constants.patch
+
+    (fetchpatch {
+      name = "CVE-2025-62382.patch";
+      url = "https://github.com/blakeblackshear/frigate/commit/4d582062fba09f69fb40658fbe02b4f527dc46af.patch";
+      hash = "sha256-AqIpE3CHI/YADr3wb6bdvZGxrtBy26+dsrMt9CZTA40=";
+    })
+  ];
 
   postPatch = ''
     echo 'VERSION = "${version}"' > frigate/version.py
