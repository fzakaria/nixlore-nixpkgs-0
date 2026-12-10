From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] nixos/run-qemu: eliminate need for additional tmpdir for virtiofsd
Date: Thu, 10 Dec 2026 02:44:22 +0000
Message-ID: <600131.patch.86c67e3ec7d8@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/86c67e3ec7d84455e8d0fa4ca5764d9612eeca4d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes more sense IMHO to have its sockets live in the TMPDIR that is
used for everything else. Also allows us to remove one `needsVirtiofs`
condition from the bash code.
---
 nixos/modules/virtualisation/qemu-vm.nix         |  6 +-----
 .../virtualisation/run-qemu/run_qemu/__init__.py | 16 ++++++++++------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index a4490c8d01a9..fcf1b3d19546 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -291,10 +291,6 @@ let
 
     cd "$TMPDIR"
 
-    ${lib.optionalString needsVirtiofs ''
-      export NIX_VIRTIOFS_DIR=$(mktemp -d)
-    ''}
-
     # Start QEMU.
     exec ${lib.getExe runScript} ${lib.optionalString cfg.qemu.forceAccel "--force-accel"} \
       ${lib.optionalString needsVirtiofs ''
@@ -1305,7 +1301,7 @@ in
           tag: share:
           if useVirtiofs then
             [
-              "-chardev socket,id=${tag},path=$NIX_VIRTIOFS_DIR/${tag}"
+              "-chardev socket,id=${tag},path=virtiofsd/${tag}"
               "-device vhost-user-fs-pci,chardev=${tag},tag=${tag}"
             ]
           else
diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
index abe2db032e3e..877a70df37d9 100644
--- a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
@@ -6,7 +6,6 @@ import signal
 import subprocess
 from contextlib import AsyncExitStack, asynccontextmanager
 from dataclasses import dataclass
-from os import environ
 from pathlib import Path
 from sys import exit, platform
 
@@ -117,6 +116,7 @@ class Settings:
     qemu_args: list[str]
     force_accel: bool
     empty_disk_images: list[int]
+    virtiofs_dir: Path
 
 
 def extract_arguments() -> Settings:
@@ -139,6 +139,12 @@ def extract_arguments() -> Settings:
         default=[],
         help="Empty disk images to create. Each value is the size in MiB.",
     )
+    parser.add_argument(
+        "--virtiofs-dir",
+        type=Path,
+        default=Path("virtiofsd"),
+        help="State dir where socket of each virtiofsd instance is saved. Assumed to be inside the TMPDIR and thus not cleaned up on its own.",
+    )
 
     args, qemu_args = parser.parse_known_args()
     if not qemu_args:
@@ -168,6 +174,7 @@ def extract_arguments() -> Settings:
         qemu_args=qemu_args,
         force_accel=args.force_accel,
         empty_disk_images=args.empty_disk_images,
+        virtiofs_dir=args.virtiofs_dir,
     )
 
 
@@ -184,10 +191,7 @@ async def amain():
                 "virtiofsd is only supported on Linux! Use 9pfs with this wrapper on other platforms!"
             )
 
-        try:
-            virtiofs_dir = Path(environ["NIX_VIRTIOFS_DIR"])
-        except KeyError:
-            fatal_error("NIX_VIRTIOFS_DIR is unset!")
+        settings.virtiofs_dir.mkdir(exist_ok=True, parents=True)
 
     await asyncio.gather(
         *(
@@ -199,7 +203,7 @@ async def amain():
     async with AsyncExitStack() as virtiofsds:
         await asyncio.gather(
             *(
-                virtiofsds.enter_async_context(virtiofsd(virtiofs_dir, *defin))
+                virtiofsds.enter_async_context(virtiofsd(settings.virtiofs_dir, *defin))
                 for defin in settings.virtiofsds
             )
         )
