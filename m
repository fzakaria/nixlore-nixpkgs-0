From: "Herman Fries" <baracoder@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains.*: Make libraries for jcef plugin available
Date: Tue, 11 Aug 2026 00:33:21 +0000
Message-ID: <551316.patch.075a746c8849@nixpkgs.nixlore.dev>
In-Reply-To: <551316@nixpkgs.nixlore.dev>
References: <551316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551316/commits/075a746c884981c95dba5643f75d9c9e7b58ee6a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currenly fails with Rider.Backend: error while loading
  shared libraries: libstdc++.so.6: cannot open shared object file: No
such file or directory

(cherry picked from commit e9deeb109525111ac70115507bc0b44409e2c7a7)
---
 .../editors/jetbrains/builder/linux.nix       | 52 ++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index edaf0959e1fe..cf744d729c4c 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -23,6 +23,26 @@
   libGL,
   libx11,
 
+  # bundled jcef-plugin
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  libgbm,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  pango,
+
   jdk,
   vmopts ? null,
   forceWayland ? null,
@@ -88,6 +108,24 @@ lib.extendMkDerivation {
         libx11
         # required for the bundled jcef-plugin
         udev
+        alsa-lib
+        at-spi2-atk
+        at-spi2-core
+        atk
+        cairo
+        cups
+        dbus
+        libgbm
+        libxcb
+        libxcomposite
+        libxdamage
+        libxext
+        libxfixes
+        libxkbcommon
+        libxrandr
+        nspr
+        nss
+        pango
       ];
 
       nativeBuildInputs = nativeBuildInputs ++ [
@@ -106,6 +144,19 @@ lib.extendMkDerivation {
           patch -F3 -p1 < ${../patches/jetbrains-remote-dev.patch}
         fi
 
+        # The bundled libraries of the remote dev server are not used (see the patch above),
+        # so drop them. This has to happen before autoPatchelfHook runs, otherwise their
+        # directory ends up in the RPATH of unrelated binaries, see below.
+        rm -rf plugins/remote-dev-server/selfcontained
+
+        # libjcef.so has "." in its RPATH. autoPatchelfHook follows the RPATHs of the
+        # libraries it indexes and resolves that "." against the build directory, which
+        # makes it prefer bundled copies of libraries over the ones from nixpkgs and
+        # bake build-time-only paths into the RPATHs it writes.
+        if [ -e plugins/jcef-plugin/jcef/libjcef.so ]; then
+          patchelf --set-rpath '$ORIGIN' plugins/jcef-plugin/jcef/libjcef.so
+        fi
+
         vmopts_file=bin/linux/${vmoptsName}
         if [[ ! -f $vmopts_file ]]; then
           vmopts_file=bin/${vmoptsName}
@@ -179,7 +230,6 @@ lib.extendMkDerivation {
         fi
 
         ln -s "$launcher" $out/bin/$pname
-        rm -rf $out/$pname/plugins/remote-dev-server/selfcontained/
         echo -e '#!/usr/bin/env bash\n'"$out/$pname/bin/remote-dev-server.sh"' "$@"' > $out/$pname/bin/remote-dev-server-wrapped.sh
         chmod +x $out/$pname/bin/remote-dev-server-wrapped.sh
         ln -s "$out/$pname/bin/remote-dev-server-wrapped.sh" $out/bin/$pname-remote-dev-server
