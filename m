From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quodlibet: broken on darwin
Date: Wed, 27 May 2026 13:50:51 +0000
Message-ID: <524855.patch.3771880fb682@nixpkgs.nixlore.dev>
In-Reply-To: <524855@nixpkgs.nixlore.dev>
References: <524855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524855/commits/3771880fb682a805f022d1c350692ced5183759f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after adding the required pyobjc frameworks, it crashes on:

```
0   CoreFoundation                	       0x184e7d1b4 __exceptionPreprocess + 164
1   libobjc.A.dylib               	       0x18490691c objc_exception_throw + 88
2   CoreFoundation                	       0x184e7d0b0 +[NSException exceptionWithName:reason:userInfo:] + 0
3   AppKit                        	       0x18920c8d4 __33+[NSAppearance _initializeCoreUI]_block_invoke + 88
4   libdispatch.dylib             	       0x184bb04b0 _dispatch_client_callout + 16
5   libdispatch.dylib             	       0x184b99630 _dispatch_once_callout + 32
6   AppKit                        	       0x18922b704 +[NSAppearance _aquaAppearance] + 60
7   AppKit                        	       0x18920c03c +[NSAppearance appearanceNamed:] + 32
8   AppKit                        	       0x18920b620 -[NSSystemAppearanceProxy init] + 124
9   AppKit                        	       0x18920b594 __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
10  libdispatch.dylib             	       0x184bb04b0 _dispatch_client_callout + 16
11  libdispatch.dylib             	       0x184b99630 _dispatch_once_callout + 32
12  AppKit                        	       0x18920b570 +[NSSystemAppearanceProxy systemProxy] + 60
13  AppKit                        	       0x18920b500 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 32
14  AppKit                        	       0x189209298 -[NSApplication init] + 972
15  AppKit                        	       0x189208d00 +[NSApplication sharedApplication] + 128
16  libgdk-3.0.dylib              	       0x10b6e43e8 _gdk_quartz_display_open + 208
```
---
 pkgs/applications/audio/quodlibet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 26e6716018fe..74ec1c8bbf5d 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   tag ? "",
 
@@ -196,5 +197,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://quodlibet.readthedocs.io/en/latest";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
