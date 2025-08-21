From: "b521f771d8991e6f1d8e65ae05a8d783" <kiwi-uncurled-salt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] added a small patch to Foundation.h so that it does not conflict with swift any more
Date: Thu, 21 Aug 2025 11:31:15 +0000
Message-ID: <435551.patch.dbb0dd9905e1@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/dbb0dd9905e1a9544a8e75b7d555865ff5c3a0af
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base/fixup-paths.patch | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gn/gnustep-base/fixup-paths.patch b/pkgs/by-name/gn/gnustep-base/fixup-paths.patch
index fa28412dbf62..fbdaab4cd763 100644
--- a/pkgs/by-name/gn/gnustep-base/fixup-paths.patch
+++ b/pkgs/by-name/gn/gnustep-base/fixup-paths.patch
@@ -371,3 +371,15 @@ diff -r -u gnustep-base-1.24.7/Source/NSPathUtilities.m gnustep-base-1.24.7.patc
  
    count = [paths count];
    for (i = 0; i < count; i++)
+
+--- gnustep-base-1.24.7/Headers/Foundation/Foundation.h
++++ gnustep-base-1.24.7/Headers/Foundation/Foundation.h
+@@ -1,5 +1,5 @@
+ #import <Foundation/NSZone.h>
+ 
+ #ifdef __has_include
+-#  if __has_include(<CoreFoundation/CoreFoundation.h>)
++#  if __has_include(<CoreFoundation/CoreFoundation.h>) && !__has_include(<CoreFoundation/ForSwiftFoundationOnly.h>)
+ #    include <CoreFoundation/CoreFoundation.h>
+ #  endif
+ #  if __has_include(<dispatch/dispatch.h>)
