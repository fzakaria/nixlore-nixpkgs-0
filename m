From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvm: fix musl native-image linking with GCC >= 16
Date: Mon, 05 Oct 2026 10:25:05 +0000
Message-ID: <570456.patch.bb64d4f9c039@nixpkgs.nixlore.dev>
In-Reply-To: <570456@nixpkgs.nixlore.dev>
References: <570456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570456/commits/bb64d4f9c039c68e02c4346d76009d53fd558507
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC >= 16 implicitly links `-latomic_asneeded`, whose library lives in
the C compiler's libdir. musl-gcc overrides the library search path via
its specs file, so every static native-image link using `--libc=musl`
failed with "cannot find -latomic_asneeded".

Turn the musl-gcc shim from a symlink into a wrapper that passes
`-fno-link-libatomic`, mirroring the workaround in
pkgs/by-name/en/enroot/package.nix.

Verified: `nix build .#graalvmPackages.graalvm-ce-musl` now passes its
`--static --libc=musl` install check on x86_64-linux.

Assisted-by: opencode (GLM glm-5.3-flash)
---
 .../graalvm/community-edition/buildGraalvm.nix         | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index d65b4775fae4..ce43b3d1170f 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -69,11 +69,17 @@ let
     ++ extraCLibs
   );
 
-  # GraalVM 21.3.0+ expects musl-gcc as <system>-musl-gcc
+  # GraalVM 21.3.0+ expects musl-gcc as <system>-musl-gcc.
+  # Wrapper (not symlink) because GCC >= 16 implicitly links -latomic_asneeded,
+  # which is not on musl-gcc's library search path.
   musl-gcc = (
     runCommandCC "musl-gcc" { } ''
       mkdir -p $out/bin
-      ln -s ${lib.getDev musl}/bin/musl-gcc $out/bin/${stdenv.hostPlatform.system}-musl-gcc
+      cat > $out/bin/${stdenv.hostPlatform.system}-musl-gcc <<EOF
+        #!/bin/sh
+        exec ${lib.getDev musl}/bin/musl-gcc -fno-link-libatomic "\$@"
+      EOF
+      chmod +x $out/bin/${stdenv.hostPlatform.system}-musl-gcc
     ''
   );
   binPath = lib.makeBinPath (lib.optionals useMusl [ musl-gcc ] ++ [ stdenv.cc ]);
