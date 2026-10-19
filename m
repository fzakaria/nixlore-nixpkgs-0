From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] doc/nixos-tests: Prefer `socat` over `telnet` for PDB debug sessions
Date: Mon, 19 Oct 2026 04:20:58 +0000
Message-ID: <575840.patch.998d51c9db78@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/998d51c9db78ce3e1e57db5b5de41769bf9acfd8
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`socat` can hook into `readline`, allowing rich line-editing functions
and an interactive history. `telnet`, on the other hand, mangles certain
inputs (such as arrow keys), which makes interactive debugging tedious.
---
 .../manual/development/writing-nixos-tests.section.md    | 2 +-
 nixos/lib/test-driver/src/test_driver/debug.py           | 3 +++
 nixos/lib/testing/run.nix                                | 9 +++++----
 3 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index c89f840adfe5..355611cadeb9 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -497,7 +497,7 @@ There, you can attach to a [`pdb`](https://docs.python.org/3/library/pdb.html) s
 to step through the Python test script:
 
 ```
-bash# telnet 127.0.0.1 4444
+bash# socat readline tcp:127.0.0.1:4444
 pdb$
 ```
 
diff --git a/nixos/lib/test-driver/src/test_driver/debug.py b/nixos/lib/test-driver/src/test_driver/debug.py
index 25423c35a3d8..2b786452e088 100644
--- a/nixos/lib/test-driver/src/test_driver/debug.py
+++ b/nixos/lib/test-driver/src/test_driver/debug.py
@@ -42,6 +42,9 @@ class Debug(DebugAbstract):
         self.logger.log_test_error(
             f"Breakpoint reached, run 'sudo {self.attach} {pattern}'"
         )
+        self.logger.log_test_error(
+            f"Afterward, run 'socat readline tcp:{host}:{port}' to attach a debugger"
+        )
         os.environ["bashInteractive"] = shutil.which("bash")  # ty: ignore[invalid-assignment]
         if os.fork() == 0:
             subprocess.run(["sleep", pattern])
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 80edde157601..25372bd23bdd 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -100,8 +100,8 @@ in
       description = ''
         Halt test execution after any test fail and provide the possibility to
         hook into the sandbox to connect with either the test driver via
-        `telnet localhost 4444` or with the VMs via SSH and vsocks (see also
-        `sshBackdoor.enable`).
+        `socat readline tcp:127.0.0.1:4444` or with the VMs via SSH and vsocks
+        (see also `sshBackdoor.enable`).
       '';
     };
 
@@ -162,8 +162,9 @@ in
 
         nativeBuildInputs = lib.optionals config.enableDebugHook [
           hostPkgs.openssh
-          hostPkgs.inetutils
-          hostPkgs.socat # to allow SSH backdoor connections for systemd-nspawn containers
+          # For SSH backdoor connections in systemd-nspawn containers and PDB with interactive
+          # line-editing
+          hostPkgs.socat
         ];
 
         buildCommand = ''
