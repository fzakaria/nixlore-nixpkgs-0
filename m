From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] qemu-vm: port emptyDiskImages
Date: Thu, 10 Dec 2026 02:44:20 +0000
Message-ID: <600131.patch.816fae754d09@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/816fae754d092a32afe2875e8c7a26b3c2478ed0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix      | 22 ++++++------
 .../run-virtiofsd-qemu/default.nix            |  6 ++--
 .../run-virtiofsd-qemu/package.nix            |  4 ++-
 .../run_virtiofsd_qemu/__init__.py            | 34 +++++++++++++++++++
 4 files changed, 51 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index f8bf51cc29a4..3227122d162d 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -29,7 +29,9 @@ let
 
   consoles = lib.concatMapStringsSep " " (c: "console=${c}") cfg.qemu.consoles;
 
-  runScript = hostPkgs.callPackage ./run-virtiofsd-qemu { };
+  runScript = hostPkgs.callPackage ./run-virtiofsd-qemu {
+    inherit qemu;
+  };
 
   driveOptions =
     { ... }:
@@ -289,17 +291,6 @@ let
 
     cd "$TMPDIR"
 
-    ${lib.pipe cfg.emptyDiskImages [
-      (lib.imap0 (
-        idx:
-        { size, ... }:
-        ''
-          test -e "empty${toString idx}.qcow2" || ${qemu}/bin/qemu-img create -f qcow2 "empty${toString idx}.qcow2" "${toString size}M"
-        ''
-      ))
-      (builtins.concatStringsSep "")
-    ]}
-
     ${lib.optionalString needsVirtiofs ''
       export NIX_VIRTIOFS_DIR=$(mktemp -d)
     ''}
@@ -323,6 +314,13 @@ let
           )
         } \
       ''} \
+      ${
+        lib.optionalString (cfg.emptyDiskImages != [ ]) ''
+          --empty-disk-images ${
+            lib.concatMapStringsSep " " ({ size, ... }: toString size) cfg.emptyDiskImages
+          } \
+        ''
+      } \
       -- \
       ${
         qemu-common.qemuBinaryWith {
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
index eb843221e7a7..7faf2b7d6bb1 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/default.nix
@@ -1,3 +1,5 @@
-{ python3Packages }:
+{ python3Packages, qemu }:
 
-python3Packages.callPackage ./package.nix { }
+python3Packages.callPackage ./package.nix {
+  inherit qemu;
+}
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
index ebc6f0eee2b4..c461df0894f6 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
@@ -8,6 +8,7 @@
   ty,
   makeBinaryWrapper,
   darwin,
+  qemu,
 }:
 
 buildPythonApplication {
@@ -42,7 +43,8 @@ buildPythonApplication {
     wrapProgram $out/bin/run-virtiofsd-qemu \
       --prefix PATH : "${
         lib.makeBinPath (
-          lib.optionals stdenv.hostPlatform.isLinux [ virtiofsd ]
+          [ qemu ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [ virtiofsd ]
           ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.system_cmds ]
         )
       }"
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index e707864d5321..abe2db032e3e 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -18,6 +18,24 @@ def fatal_error(msg: str):
     exit(1)
 
 
+async def create_empty_disk_image(target: Path, size: int):
+    loop = asyncio.get_running_loop()
+    if not await loop.run_in_executor(None, lambda: target.exists()):
+        cmd = [
+            "qemu-img",
+            "create",
+            "-f",
+            "qcow2",
+            target,
+            f"{size}M",
+        ]
+
+        proc = await asyncio.create_subprocess_exec(*cmd)
+        returncode = await proc.wait()
+        if returncode != 0:
+            raise subprocess.CalledProcessError(returncode=returncode, cmd=cmd)
+
+
 @asynccontextmanager
 async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag: str):
     socket_path = virtiofs_dir / tag
@@ -98,6 +116,7 @@ class Settings:
     virtiofsds: list[tuple[str, Path, str, str]]
     qemu_args: list[str]
     force_accel: bool
+    empty_disk_images: list[int]
 
 
 def extract_arguments() -> Settings:
@@ -113,6 +132,13 @@ def extract_arguments() -> Settings:
         action="store_true",
         help="Whether it's intended to run with an accelerator.",
     )
+    parser.add_argument(
+        "--empty-disk-images",
+        nargs="+",
+        type=int,
+        default=[],
+        help="Empty disk images to create. Each value is the size in MiB.",
+    )
 
     args, qemu_args = parser.parse_known_args()
     if not qemu_args:
@@ -141,6 +167,7 @@ def extract_arguments() -> Settings:
         virtiofsds=defs,
         qemu_args=qemu_args,
         force_accel=args.force_accel,
+        empty_disk_images=args.empty_disk_images,
     )
 
 
@@ -162,6 +189,13 @@ async def amain():
         except KeyError:
             fatal_error("NIX_VIRTIOFS_DIR is unset!")
 
+    await asyncio.gather(
+        *(
+            create_empty_disk_image(Path(f"empty{idx}.qcow2"), size)
+            for idx, size in enumerate(settings.empty_disk_images)
+        )
+    )
+
     async with AsyncExitStack() as virtiofsds:
         await asyncio.gather(
             *(
