From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quartus-prime: fix build on aarch64-linux systems using x86 binfmt
Date: Wed, 21 Oct 2026 07:49:30 +0000
Message-ID: <576729.patch.d0df80fc8d2a@nixpkgs.nixlore.dev>
In-Reply-To: <576729@nixpkgs.nixlore.dev>
References: <576729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576729/commits/d0df80fc8d2a106153fe7b3ef3019b7c088961e7
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/qu/quartus-prime-lite/quartus.nix | 35 ++++++++++++-------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 50d2e78dff37..af46e6429f29 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -3,6 +3,7 @@
   lib,
   unstick,
   unzip,
+  pkgsCross,
   fetchurl,
   variant,
   withQuesta ? true,
@@ -86,18 +87,28 @@ stdenv.mkDerivation (finalAttrs: {
   )
   + ''
     echo "executing installer..."
-    # "Could not load seccomp program: Invalid argument" might occur if unstick
-    # itself is compiled for x86_64 instead of the non-x86 host. In that case,
-    # override the input.
-    unstick $TEMP/${finalAttrs.finalPackage.passthru.mainInstaller} \
-      --disable-components ${
-        lib.concatStringsSep "," (
-          disabledComponents
-          ++ lib.optional (!withQuesta) "questa_fse"
-          ++ lib.attrValues (lib.removeAttrs finalAttrs.finalPackage.passthru.deviceIds supportedDevices)
-        )
-      } \
-      --mode unattended --installdir $out --accept_eula 1
+    # seccomp bpf syscall is unsupported by qemu-user/rosetta-linux,
+    # so try an aarch64 native version if the x86_64 version fails;
+    # this is impure but morally okay because the output is
+    # identical. aarch64 unstick is included even on regular x86_64
+    # to ensure the output hash of quartus is consistent
+    set +e
+    for unstick in unstick ${pkgsCross.aarch64-multiplatform.pkgsStatic.unstick}/bin/unstick; do
+      $unstick $TEMP/${finalAttrs.finalPackage.passthru.mainInstaller} \
+        --disable-components ${
+          lib.concatStringsSep "," (
+            disabledComponents
+            ++ lib.optional (!withQuesta) "questa_fse"
+            ++ lib.attrValues (lib.removeAttrs finalAttrs.finalPackage.passthru.deviceIds supportedDevices)
+          )
+        } \
+        --mode unattended --installdir $out --accept_eula 1 && break
+    done
+    if [ $? -ne 0 ]; then
+      echo "could not execute unstick; supported native host systems are x86_64 and aarch64"
+      exit 1
+    fi
+    set -e
 
     echo "installer log:"
     cat "$out/logs/quartus-${finalAttrs.version}-linux-install.log"
