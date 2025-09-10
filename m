From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glib: disable gobject-introspection temporarily
Date: Wed, 10 Sep 2025 18:42:57 +0000
Message-ID: <441853.patch.0d8f836111fa@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853/commits/0d8f836111fa278cee9e88209b4237d034ef43b4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

infinite recursion in gobject-introspection/wrapper.nix... have yet to
figure that out.
---
 pkgs/by-name/gl/glib/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 99e289918ecd..f1ad8dc6f61d 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -37,9 +37,7 @@
   libsysprof-capture,
   mesonEmulatorHook,
   withIntrospection ?
-    stdenv.hostPlatform.emulatorAvailable buildPackages
-    && lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.isLittleEndian == stdenv.buildPlatform.isLittleEndian,
+    false,
 }:
 
 assert stdenv.hostPlatform.isLinux -> util-linuxMinimal != null;
