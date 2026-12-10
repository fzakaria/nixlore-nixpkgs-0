From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] run-virtiofsd-qemu: also use this on Darwin
Date: Thu, 10 Dec 2026 02:44:15 +0000
Message-ID: <600131.patch.f14e965ac4fa@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/f14e965ac4fa5b620a51274926d71c85a3c08a7a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's two reasons I'm proposing this:

* Less special-casing in the qemu-vm code.
* Long-term I'd like to have a single start script again, having the
  Shell program call a Python program is an intermediate step. As such,
  the Python code should always run, not only on Linux for virtiofsd.
---
 nixos/modules/virtualisation/qemu-vm.nix      | 36 +++++++++----------
 .../run-virtiofsd-qemu/package.nix            | 18 +++++-----
 .../run_virtiofsd_qemu/__init__.py            | 19 ++++++----
 3 files changed, 40 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index e083d074e047..56c4b013d2de 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -334,25 +334,25 @@ let
     ''}
 
     # Start QEMU.
-    exec ${lib.optionalString needsVirtiofs ''
-      ${lib.getExe runScript} \
-      --virtiofs-paths ${
-        lib.concatStringsSep " " (
-          lib.mapAttrsToList (
-            tag: share:
-            "${tag}:${share.source}:${share.cache}:${
-              if !share.writable then
-                "readonly"
-              else if share.writeback then
-                "writeback"
-              else
-                "readwrite"
-            }"
-          ) cfg.sharedDirectories
-        )
-      } \
+    exec ${lib.getExe runScript} \
+      ${lib.optionalString needsVirtiofs ''
+        --virtiofs-paths ${
+          lib.concatStringsSep " " (
+            lib.mapAttrsToList (
+              tag: share:
+              "${tag}:${share.source}:${share.cache}:${
+                if !share.writable then
+                  "readonly"
+                else if share.writeback then
+                  "writeback"
+                else
+                  "readwrite"
+              }"
+            ) cfg.sharedDirectories
+          )
+        } \
+      ''} \
       -- \
-    ''} \
       ${
         qemu-common.qemuBinaryWith {
           qemuPkg = qemu;
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
index 1353cca38f5f..4865ee34f71c 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/package.nix
@@ -1,10 +1,12 @@
 {
+  stdenv,
   lib,
   buildPythonApplication,
   virtiofsd,
   ruff,
   setuptools,
   ty,
+  makeBinaryWrapper,
 }:
 
 buildPythonApplication {
@@ -14,21 +16,13 @@ buildPythonApplication {
 
   src = ./.;
 
-  postPatch = ''
-    substituteInPlace ./run_virtiofsd_qemu/__init__.py \
-      --replace-fail "@virtiofsd@" "${lib.getExe virtiofsd}"
-  '';
-
   build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
-    virtiofsd
-  ];
-
   doCheck = true;
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
   nativeCheckInputs = [
     ruff
     ty
@@ -43,7 +37,13 @@ buildPythonApplication {
     ruff format --check --diff .
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/run-virtiofsd-qemu \
+      --prefix PATH : "${lib.makeBinPath (lib.optionals stdenv.hostPlatform.isLinux [ virtiofsd ])}"
+  '';
+
   meta = {
     mainProgram = "run-virtiofsd-qemu";
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index ab6724c8066a..a25a9e0cd6e9 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -5,7 +5,7 @@ import signal
 from contextlib import AsyncExitStack, asynccontextmanager
 from os import environ
 from pathlib import Path
-from sys import exit
+from sys import exit, platform
 
 logger = logging.getLogger(__name__)
 
@@ -19,7 +19,7 @@ def fatal_error(msg: str):
 async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag: str):
     socket_path = virtiofs_dir / tag
     proc = await asyncio.create_subprocess_exec(
-        "@virtiofsd@",
+        "virtiofsd",
         f"--socket-path={socket_path}",
         f"--shared-dir={source.resolve()}",
         *([] if flag == "readwrite" else [f"--{flag}"]),
@@ -59,6 +59,7 @@ def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
     parser.add_argument(
         "--virtiofs-paths",
         nargs="+",
+        default=[],
         help="Paths to be exposed with virtiofsd in the format 'tag:source:cache:mode'",
     )
 
@@ -92,10 +93,16 @@ async def amain():
     logging.basicConfig(format="%(levelname)s: %(funcName)s: %(message)s")
     args, qemu_args = extract_arguments()
 
-    try:
-        virtiofs_dir = Path(environ["NIX_VIRTIOFS_DIR"])
-    except KeyError:
-        fatal_error("NIX_VIRTIOFS_DIR is unset!")
+    if args:
+        if platform != "linux":
+            fatal_error(
+                "virtiofsd is only supported on Linux! Use 9pfs with this wrapper on other platforms!"
+            )
+
+        try:
+            virtiofs_dir = Path(environ["NIX_VIRTIOFS_DIR"])
+        except KeyError:
+            fatal_error("NIX_VIRTIOFS_DIR is unset!")
 
     async with AsyncExitStack() as virtiofsds:
         await asyncio.gather(
