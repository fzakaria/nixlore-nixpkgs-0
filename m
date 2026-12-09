From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gn: unbreak 0-unstable-2026-11-05 for upcoming chromium M159
Date: Wed, 09 Dec 2026 00:22:56 +0000
Message-ID: <599648.patch.a6d43430a3ad@nixpkgs.nixlore.dev>
In-Reply-To: <599648@nixpkgs.nixlore.dev>
References: <599648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599648/commits/a6d43430a3ad09adb380f3ddb6043d9cb5a4579a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke in https://gn-review.googlesource.com/c/gn/+/27780, which is
[part] of the gn version pinned by the upcoming chromium M159 release.

[part]: https://gn.googlesource.com/gn/+log/938087829fcbcc8fd87835ee301dd522c7637685..4df39f484f1f49f5c7f6264adc88d27811cb7b00?pretty=fuller

(cherry picked from commit 69a6084813401e6e48b6383abaabf3e1f3737b0a)
---
 pkgs/by-name/gn/gn/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 3cc315badcd7..b3f154d00ab1 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -52,6 +52,14 @@ stdenv.mkDerivation {
   # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
   hardeningDisable = [ "format" ];
 
+  # build/gen.py picks wrong linker from $LD (binutils wrapper)
+  # instead of $CXX (gcc) since https://gn-review.googlesource.com/c/gn/+/27780:
+  # /nix/store/[...]-binutils-2.46/bin/ld.bfd: unrecognized option '-Wl,--gc-sections'
+  postPatch = lib.optionalDrvAttr (lib.versionAtLeast version "0-unstable-2026-11-05") ''
+    substituteInPlace build/gen.py \
+      --replace-fail "ld = os.environ.get('LD', cxx)" "ld = cxx"
+  '';
+
   configurePhase = ''
     runHook preConfigure
 
