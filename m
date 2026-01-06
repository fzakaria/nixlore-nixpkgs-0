From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: fix cygwin build
Date: Tue, 06 Jan 2026 02:10:21 +0000
Message-ID: <476288.c3712821899@nixpkgs.nixlore.dev>
In-Reply-To: <476288@nixpkgs.nixlore.dev>
References: <476288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476288#issuecomment-3712821899
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this approach for keeping the patches in a shared location (`gnulib.passthru.patches`, Cc: @stv0g)?

This will also allow `hello` to be patched properly instead of disabling fortify, and `gnum4` is also broken in the same way, so it can be fixed by:
```
commit 7f46e6c91e535bfed8edb567c9e82c98fdc7e527
Author: David McFarland <corngood@gmail.com>
Date:   Mon Jan 5 22:03:09 2026 -0400

    gnum4: fix cygwin build

diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
index 7f11614842a2..768fdf4a3b24 100644
--- a/pkgs/by-name/gn/gnum4/package.nix
+++ b/pkgs/by-name/gn/gnum4/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gnulib,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -18,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rGmJ7l0q7YFzl4BjDMLOCX4qZUb+uWpKVNs31GoUUuQ=";
   };
 
+  patches = lib.optional stdenv.hostPlatform.isCygwin
+    gnulib.patches.memcpy-fix-backport-250512;
+
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
   postPatch = ''
```
I would make separate PRs for those two packages.
