From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] quartus-prime-lite: use concatLines to ensure trailing newlines
Date: Mon, 19 Oct 2026 13:01:23 +0000
Message-ID: <575988.patch.ea52bbc8e766@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988/commits/ea52bbc8e7669784f8180644bd91811574142d1c
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index fd59a7643383..df384c13ade4 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       chmod u+w,+x $TEMP/${installer.name}
       patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $TEMP/${installer.name}
     ''))
-    (lib.concatStringsSep "\n")
+    lib.concatLines
   ]
   + (
     let
@@ -75,13 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
       ))
       # See NOTE above `map` that iterates the installers.
       (map (component: "ln -s ${component} $TEMP/${component.name}"))
-      (lib.concatStringsSep "\n")
+      lib.concatLines
     ]
   )
-  # New line preceding the below bash commands is required for the `echo` below
-  # to be in its own line.
   + ''
-
     echo "executing installer..."
     # "Could not load seccomp program: Invalid argument" might occur if unstick
     # itself is compiled for x86_64 instead of the non-x86 host. In that case,
