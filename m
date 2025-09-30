From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] cc-wrapper: add w32api paths on cygwin
Date: Tue, 30 Sep 2025 21:30:55 +0000
Message-ID: <447586.patch.cba263139f38@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/cba263139f38810cad8009f0936726611eaf13fe
X-GitHub-Login: PowerUser64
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
