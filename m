From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pidgin: disable gtkspell
Date: Fri, 24 Jul 2026 02:07:05 +0000
Message-ID: <545093.patch.f4828f51ce67@nixpkgs.nixlore.dev>
In-Reply-To: <545093@nixpkgs.nixlore.dev>
References: <545093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545093/commits/f4828f51ce67731a98ce30cab2773a9df20f4aa7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtkspell is optional, and is being removed from Nixpkgs due to its
dependence on GTK 2.
---
 .../networking/instant-messengers/pidgin/default.nix      | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index b30c26877e9e..491df0426dc4 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -13,7 +13,6 @@
   gst_all_1,
   gtk2,
   gtk2-x11,
-  gtkspell2,
   intltool,
   lib,
   libice,
@@ -94,7 +93,6 @@ let
       ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [
         gtk2
-        gtkspell2
         farstream
       ]
       ++ lib.optional stdenv.hostPlatform.isDarwin gtk2-x11;
@@ -126,16 +124,14 @@ let
       "--disable-nm"
       "--disable-tcl"
       "--disable-gevolution"
+      "--disable-gtkspell"
     ]
     ++ lib.optionals withCyrus_sasl [ "--enable-cyrus-sasl=yes" ]
     ++ lib.optionals withGnutls [
       "--enable-gnutls=yes"
       "--enable-nss=no"
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--disable-gtkspell"
-      "--disable-vv"
-    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-vv" ]
     ++ lib.optionals stdenv.cc.isClang [ "CFLAGS=-Wno-error=int-conversion" ];
 
     enableParallelBuilding = true;
