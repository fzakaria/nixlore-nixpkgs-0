From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/qemu-vm: fix runner help and error messages
Date: Thu, 05 Nov 2026 13:49:47 +0000
Message-ID: <583618.patch.3e0defbc730f@nixpkgs.nixlore.dev>
In-Reply-To: <583618@nixpkgs.nixlore.dev>
References: <583618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583618/commits/3e0defbc730fd7ce87b27a1d6df032e8618687a4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index 950bbc9e4533..74177acbd5a4 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -59,7 +59,7 @@ def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
     parser.add_argument(
         "--virtiofs-paths",
         nargs="+",
-        help="Paths to be exposed with virtiofsd in the format 'tag:source:mode:cache'",
+        help="Paths to be exposed with virtiofsd in the format 'tag:source:cache:mode'",
     )
 
     args, qemu_args = parser.parse_known_args()
@@ -69,7 +69,7 @@ def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
 
     if qemu_args[0] != "--":
         fatal_error(
-            "Usage error: expected command to run separated with '--' from the args pased to this program!"
+            "Usage error: expected command to run separated with '--' from the args passed to this program!"
         )
     qemu_args.pop(0)
     if not qemu_args:
@@ -81,7 +81,7 @@ def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
         args = defin.split(":")
         if len(args) != 4:
             fatal_error(
-                f"--virtio-paths definition '{defin}' doesn't have four params separated by ':'!"
+                f"--virtiofs-paths definition '{defin}' doesn't have four params separated by ':'!"
             )
         defs.append((args[0], Path(args[1]), args[2], args[3]))
 
