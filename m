From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] cc-wrapper: add w32api paths on cygwin
Date: Sat, 20 Sep 2025 00:10:51 +0000
Message-ID: <444470.patch.cba263139f38@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470/commits/cba263139f38810cad8009f0936726611eaf13fe
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Brian McKenna <brian@brianmckenna.org>
---
 pkgs/build-support/bintools-wrapper/default.nix | 3 +++
 pkgs/build-support/cc-wrapper/default.nix       | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 05f6980f0be4..178607421f09 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -346,6 +346,9 @@ stdenvNoCC.mkDerivation {
           }
         fi
       ''
+      + optionalString (libc.w32api or null != null) ''
+        echo '-L${lib.getLib libc.w32api}${libc.libdir or "/lib/w32api"}' >> $out/nix-support/libc-ldflags
+      ''
     )
 
     ##
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d0e91615eb62..74570a9d2575 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -705,6 +705,11 @@ stdenvNoCC.mkDerivation {
           include '-idirafter' ''${dir} >> $out/nix-support/libc-cflags
         done
       ''
+      + optionalString (libc.w32api or null != null) ''
+        echo '-idirafter ${lib.getDev libc.w32api}${
+          libc.incdir or "/include/w32api"
+        }' >> $out/nix-support/libc-cflags
+      ''
       + ''
 
         echo "${libc_lib}" > $out/nix-support/orig-libc
