From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srcOnly: strip permissions before copying
Date: Thu, 06 Aug 2026 05:09:07 +0000
Message-ID: <549746.patch.1847f9bfbed5@nixpkgs.nixlore.dev>
In-Reply-To: <549746@nixpkgs.nixlore.dev>
References: <549746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549746/commits/1847f9bfbed5c8c7ff793292f8fdbb7caab60f65
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/default.nix |   5 ++++-
 pkgs/build-support/src-only/tests.nix   |   8 ++++++++
 pkgs/build-support/src-only/ww.zip      | Bin 0 -> 104 bytes
 3 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/src-only/ww.zip

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index bb91c6b4bba9..127bd0313987 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -55,7 +55,10 @@ let
       ) "srcOnly: derivation has dontUnpack set, overriding" false;
 
       dontInstall = false;
-      installPhase = "cp -pr --reflink=auto -- . $out";
+      installPhase = ''
+        chmod -R go-w .
+        cp -pR --reflink=auto -- . $out
+      '';
 
       # the original derivation might've set something like outputDev = "lib", but "lib" isn't an output anymore
       # some things get confused and error if one of these is set to an output that doesn't exist
diff --git a/pkgs/build-support/src-only/tests.nix b/pkgs/build-support/src-only/tests.nix
index 039fd9eb9bb4..7b069363a96d 100644
--- a/pkgs/build-support/src-only/tests.nix
+++ b/pkgs/build-support/src-only/tests.nix
@@ -9,6 +9,7 @@
   withCFlags,
   stdenv,
   testers,
+  unzip,
 }:
 
 let
@@ -107,6 +108,12 @@ let
   structuredAttrsDrvSrc = srcOnly structuredAttrsDrv;
   structuredAttrsDrvSrcEquiv = srcOnly (getEquivAttrs structuredAttrsDrv);
 
+  worldWritable = srcOnly {
+    name = "world-writable";
+    src = ./ww.zip;
+    nativeBuildInputs = [ unzip ];
+    inherit stdenv;
+  };
 in
 
 runCommand "srcOnly-tests"
@@ -132,6 +139,7 @@ runCommand "srcOnly-tests"
         structuredAttrsDrvSrcEquiv
         structuredAttrsDrvSrc
       )
+      worldWritable
     ];
   }
   ''
diff --git a/pkgs/build-support/src-only/ww.zip b/pkgs/build-support/src-only/ww.zip
new file mode 100644
index 0000000000000000000000000000000000000000..2cb42f6c6033518a91a91a0dac9dbdca2a8637dc
GIT binary patch
literal 104
zcmWIWW@h1HfB;1Z1tpmo7#PaS^#i;andF#pD}ksMVEFF{Vu3ZVvVoY442%qh3=9kq
FQvo*K20{P;

literal 0
HcmV?d00001

