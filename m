From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] gn: unbreak 0-unstable-2026-11-05 for upcoming chromium M159
Date: Wed, 09 Dec 2026 16:43:13 +0000
Message-ID: <599916.patch.69a608481340@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/69a6084813401e6e48b6383abaabf3e1f3737b0a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke in https://gn-review.googlesource.com/c/gn/+/27780, which is
[part] of the gn version pinned by the upcoming chromium M159 release.

[part]: https://gn.googlesource.com/gn/+log/938087829fcbcc8fd87835ee301dd522c7637685..4df39f484f1f49f5c7f6264adc88d27811cb7b00?pretty=fuller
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
 
