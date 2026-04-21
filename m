From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] bash: disable getentropy + strchrnul for iOS
Date: Tue, 21 Apr 2026 14:27:31 +0000
Message-ID: <512100.patch.68e33ee4eb98@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/68e33ee4eb98b28c8242e8e52a579c83294de675
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getentropy is private API on iOS (App Store rejection); strchrnul needs
iOS 18.4+ and only trips -Wunguarded-availability-new.
---
 pkgs/shells/bash/5.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..abd94866bd03 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -27,6 +27,15 @@ let
       inherit sha256;
     }
   );
+
+  isIos = stdenv.hostPlatform.isiOS;
+  iosBelow = v: isIos && lib.versionOlder (stdenv.hostPlatform.darwinMinVersion or "0") v;
+
+  # strchrnul needs iOS 18.4
+  iosCflags = lib.optionalString (iosBelow "18.4") "-Wno-unguarded-availability-new";
+
+  # getentropy is a private API and will be rejected from App Store
+  iosConfigureFlags = lib.optionals isIos [ "ac_cv_func_getentropy=no" ];
 in
 lib.warnIf (withDocs != null)
   ''
@@ -87,7 +96,8 @@ lib.warnIf (withDocs != null)
     # this hack should be removed.
     + lib.optionalString stdenv.cc.isClang ''
       -std=c23
-    '';
+    ''
+    + iosCflags;
 
     patchFlags = [ "-p0" ];
 
@@ -132,7 +142,8 @@ lib.warnIf (withDocs != null)
       # /dev/fd is optional on FreeBSD. we need it to work when built on a system
       # with it and transferred to a system without it! This includes linux cross.
       "bash_cv_dev_fd=absent"
-    ];
+    ]
+    ++ iosConfigureFlags;
 
     strictDeps = true;
     # Note: Bison is needed because the patches above modify parse.y.
