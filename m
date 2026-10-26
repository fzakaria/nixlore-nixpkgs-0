From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustc: use real directories in the fastCross
Date: Mon, 26 Oct 2026 13:30:34 +0000
Message-ID: <579217.patch.66bd9d7d77b0@nixpkgs.nixlore.dev>
In-Reply-To: <579217@nixpkgs.nixlore.dev>
References: <579217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579217/commits/66bd9d7d77b0e55a5af50555d96be5cca0e1ec8f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 9bfca82c9eee..3a4f9ba1f06c 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -315,8 +315,18 @@ stdenv.mkDerivation (finalAttrs: {
         mkdir -v $doc $man
         ln -s ${rustc.unwrapped}/{bin,libexec} $out
         rm -rf -v $out/lib/rustlib/{manifest-rust-std-,}${stdenv.hostPlatform.rust.rustcTargetSpec}
-        ln -s ${rustc.unwrapped}/lib/rustlib/{manifest-rust-std-,}${stdenv.hostPlatform.rust.rustcTargetSpec} $out/lib/rustlib/
-        ln -s ${rustc.unwrapped}/lib/rustlib/etc $out/lib/rustlib/
+        ln -s ${rustc.unwrapped}/lib/rustlib/manifest-rust-std-${stdenv.hostPlatform.rust.rustcTargetSpec} $out/lib/rustlib/
+        # Only the manifest files, not whole dirs: used as stage0, the rustc-dev
+        # crates would clash, and bootstrap can't copy directory symlinks.
+        grep -h '^file:${rustc.unwrapped}/lib/rustlib/${stdenv.hostPlatform.rust.rustcTargetSpec}/' \
+          ${rustc.unwrapped}/lib/rustlib/manifest-{rustc,rust-std-${stdenv.hostPlatform.rust.rustcTargetSpec}} \
+          | while read -r f; do
+              f=''${f#file:${rustc.unwrapped}/}
+              mkdir -p $out/$(dirname $f)
+              ln -s ${rustc.unwrapped}/$f $out/$f
+            done
+        mkdir -p $out/lib/rustlib/etc
+        lndir ${rustc.unwrapped}/lib/rustlib/etc $out/lib/rustlib/etc
         echo rust-std-${stdenv.hostPlatform.rust.rustcTargetSpec} >> $out/lib/rustlib/components
         lndir ${rustc.doc} $doc
         lndir ${rustc.man} $man
