From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/82] nixos/test-driver: deprecate copy_from_vm in favour of copy_from_machine
Date: Thu, 19 Mar 2026 06:10:19 +0000
Message-ID: <501226.patch.47b08df76007@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/47b08df7600746d3d5150c86d42af7c158924a68
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../test-driver/src/test_driver/__init__.py    |  4 ++--
 .../src/test_driver/machine/__init__.py        | 18 +++++++++++-------
 nixos/tests/test-containers.nix                |  2 +-
 3 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 166562105e99..733e92d894ec 100755
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -129,8 +129,8 @@ def main() -> None:
     arg_parser.add_argument(
         "-o",
         "--output_directory",
-        help="""The path to the directory where outputs copied from the VM will be placed.
-                By e.g. Machine.copy_from_vm or Machine.screenshot""",
+        help="""The path to the directory where outputs copied from the machine will be placed.
+                By e.g. NspawnMachine.copy_from_machine or QemuMachine.screenshot""",
         default=Path.cwd(),
         type=writeable_dir,
     )
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 94f09a8fa240..3fe18676dabf 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -621,10 +621,10 @@ class BaseMachine(ABC):
             "if you want to keep the machine state, pass --keep-machine-state"
         )
 
-    def copy_from_vm(self, source: str, target_dir: str = "") -> None:
-        """Copy a file from the VM (specified by an in-VM source path) to a path
+    def copy_from_machine(self, source: str, target_dir: str = "") -> None:
+        """Copy a file from the machine (specified by an in-machine source path) to a path
         relative to `$out`. The file is copied via the `shared_dir` shared among
-        all the VMs (using a temporary directory).
+        all the machines (using a temporary directory).
         """
         # Compute the source, target, and intermediate shared file names
         vm_src = Path(source)
@@ -633,17 +633,21 @@ class BaseMachine(ABC):
             vm_shared_temp = Path("/tmp/shared") / shared_temp.name
             vm_intermediate = vm_shared_temp / vm_src.name
             intermediate = shared_temp / vm_src.name
-            # Copy the file to the shared directory inside VM
+            # Copy the file to the shared directory inside machines
             self.succeed(make_command(["mkdir", "-p", vm_shared_temp]))
             self.succeed(make_command(["cp", "-r", vm_src, vm_intermediate]))
             abs_target = self.out_dir / target_dir / vm_src.name
             abs_target.parent.mkdir(exist_ok=True, parents=True)
-            # Copy the file from the shared directory outside VM
+            # Copy the file from the shared directory outside machines
             if intermediate.is_dir():
                 shutil.copytree(intermediate, abs_target)
             else:
                 shutil.copy(intermediate, abs_target)
 
+    @warnings.deprecated("Use copy_from_machine() instead")
+    def copy_from_vm(self, source: str, target_dir: str = "") -> None:
+        self.copy_from_machine(source, target_dir)
+
     def copy_from_host_via_shell(self, source: str, target: str) -> None:
         """Copy a file from the host into the guest by piping it over the
         shell into the destination file. Works without host-guest shared folder.
@@ -669,7 +673,7 @@ class BaseMachine(ABC):
         be written to.
 
         The file is copied via the `shared_dir` directory which is shared among
-        all the VMs (using a temporary directory).
+        all the machines (using a temporary directory).
         The access rights bits will mimic the ones from the host file and
         user:group will be root:root.
         """
@@ -833,7 +837,7 @@ class QemuMachine(BaseMachine):
         Takes an optional parameter `check_return` that defaults to `True`.
         Setting this parameter to `False` will not check for the return code
         and return -1 instead. This can be used for commands that shut down
-        the VM and would therefore break the pipe that would be used for
+        the machine and would therefore break the pipe that would be used for
         retrieving the return code.
 
         A timeout for the command can be specified (in seconds) using the optional
diff --git a/nixos/tests/test-containers.nix b/nixos/tests/test-containers.nix
index 94877e2d62fb..5f393966f1ff 100644
--- a/nixos/tests/test-containers.nix
+++ b/nixos/tests/test-containers.nix
@@ -40,7 +40,7 @@
     c12.start()
 
     c1.succeed("echo hello > /hello.txt")
-    c1.copy_from_vm("/hello.txt")
+    c1.copy_from_machine("/hello.txt")
 
     c1.systemctl("start network-online.target")
     c2.systemctl("start network-online.target")
