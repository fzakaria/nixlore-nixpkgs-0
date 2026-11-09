From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mirth: rework output, drop bin, wrap mirth3 as mirthc
Date: Mon, 09 Nov 2026 07:48:38 +0000
Message-ID: <585303.patch.ee7aa6cb2479@nixpkgs.nixlore.dev>
In-Reply-To: <585303@nixpkgs.nixlore.dev>
References: <585303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585303/commits/ee7aa6cb2479bfd9831647415d5e593378134108
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix isn’t happy to have `out`less derivations. Even tho `out` is just
binaries, it’s easier to work with than `bin`. All docs, examples, lib…
other things will be kept out by default.

Keep `mirth3` the actual build, *but* provide `mirthc` as a compiler
with the stdlib already wrapped in. This allows users to make their own
wrapper with the original `mirth3`, but `mirthc` is probably what users
want/expect (I think).
---
 pkgs/by-name/mi/mirth/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index f654e4249fb6..bef10c65a9a3 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "lib"
-    "bin"
     "doc"
     "examples"
   ];
@@ -69,17 +68,17 @@ stdenv.mkDerivation (finalAttrs: {
     bin/mirth2 src/main.mth --docs "$doc/share/doc/mirth" -c
     install -Dm644 LICENSE README.md -t "$doc/share/doc/mirth"
 
-    # stages 0–2 aren’t needed anymore
-    install -Dm755 bin/mirth3 "$bin/bin/mirthc"
+    # stages 0–2 aren’t needed anymore; the unwrapped compiler is kept for
+    # users wrapping Mirth with their own stdlib & other packages
+    install -Dm755 bin/mirth3 "$out/bin/.mirthc-unwrapped"
 
     runHook postInstall
   '';
 
-  # The raw binary @ $bin needs wrapping to get the stdlib @ $lib. By wrapping
-  # it here, it will be more flexible towards allowing users to wrap the Mirth
-  # binary with their own stdlib & other packages.
+  # `mirthc` is the wrapped user entry point: the raw compiler + stdlib search
+  # path, so it works from any cwd
   postFixup = ''
-    makeBinaryWrapper "$bin/bin/mirthc" "$out/bin/mirthc" \
+    makeBinaryWrapper "$out/bin/.mirthc-unwrapped" "$out/bin/mirthc" \
       --add-flags "-P $lib/lib/mirth"
   '';
 
