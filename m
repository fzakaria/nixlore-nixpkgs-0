From: "yanmaani" <yanmaani@cock.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ida-free: add hexPatches option
Date: Fri, 27 Mar 2026 17:08:12 +0000
Message-ID: <504159.patch.5484549dea12@nixpkgs.nixlore.dev>
In-Reply-To: <504159@nixpkgs.nixlore.dev>
References: <504159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504159/commits/5484549dea120b6b3421dea83f8325834775070a
X-GitHub-Login: yanmaani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ida-free/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index d0d65d92672f..71fb7d726ea4 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -16,6 +16,7 @@
   libxkbcommon,
   makeWrapper,
   openssl,
+  perl,
   stdenv,
   libxcb-wm,
   libxcb-render-util,
@@ -31,7 +32,24 @@
   libice,
   libxcb,
   zlib,
+  hexPatches ? [],
+  # hexPatches: hex patterns to substitute in specified files immediately after
+  # install. Can be used, for example, to replace the embedded SSL certificates
+  # for compatibility with a self-hosted Lumina server.
+  # Since IDA is distributed as a binary, such patching is the only recourse
+  # available to us for interoperability purposes.
 }:
+let
+  patchScript = lib.concatMapStringsSep "\n" (p:
+    let
+      forcecntDecl =
+        lib.optionalString (p ? assertCount)
+          "my $forcecnt = ${toString p.assertCount};";
+          in ''
+      perl -0777 -pi -e '${forcecntDecl} my $cnt = (s/\Q''${\pack("H*","${p.from}")}\E/''${\pack("H*","${p.to}")}/g) || 0; die "Expected $forcecnt substitutions, did $cnt\n" if defined $forcecnt && $cnt != $forcecnt' "$IDADIR/${p.filename}"
+    ''
+  ) hexPatches;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ida-free";
   version = "9.3";
@@ -45,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     autoPatchelfHook
+    perl
   ];
 
   # We just get a runfile in $src, so no need to unpack it.
@@ -111,6 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
     $(cat $NIX_CC/nix-support/dynamic-linker) $src \
       --mode unattended --prefix $IDADIR
 
+    ${patchScript}
+
     # Copy the exported libraries to the output.
     cp $IDADIR/libida.so $out/lib
 
