From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprime: 30.8b15 -> 30.19b21
Date: Tue, 29 Jul 2025 09:29:14 +0000
Message-ID: <429307.patch.dd85d60fc9d6@nixpkgs.nixlore.dev>
In-Reply-To: <429307@nixpkgs.nixlore.dev>
References: <429307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429307/commits/dd85d60fc9d66cfa92cff9b86d7f86ee806be5a6
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprime/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
index 8cdf5f1b1479..bc4e505d54f6 100644
--- a/pkgs/by-name/mp/mprime/package.nix
+++ b/pkgs/by-name/mp/mprime/package.nix
@@ -31,13 +31,12 @@ in
 
 stdenv.mkDerivation rec {
   pname = "mprime";
-  version = "30.8b15";
-
+  version = "30.19b21";
   src = fetchurl {
-    url = "https://www.mersenne.org/ftp_root/gimps/p95v${
+    url = "https://download.mersenne.ca/gimps/v30/30.19/p95v${
       lib.replaceStrings [ "." ] [ "" ] version
     }.source.zip";
-    hash = "sha256-CNYorZStHV0aESGX9LfLZ4oD5PFR2UOFLN1MiLaKw58=";
+    hash = "sha256-vchDpUem+R3GcASj77zZmFivfbB17Nd7cYiyPlrCzio=";
   };
 
   postPatch = ''
@@ -88,6 +87,7 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "x86_64-darwin"
     ];
+    maintainers = with maintainers; [ dstremur ];
     mainProgram = "mprime";
   };
 }
