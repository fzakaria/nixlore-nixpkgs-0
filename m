From: "DavHau" <need-more-ram@DavHau.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/switch-test: test switching with a closed output pipe
Date: Sun, 08 Nov 2026 15:40:50 +0000
Message-ID: <584979.patch.ac297c02b8df@nixpkgs.nixlore.dev>
In-Reply-To: <584979@nixpkgs.nixlore.dev>
References: <584979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584979/commits/ac297c02b8df48493ea1db3e75166d91cf04111b
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run switch-to-configuration with stdout/stderr connected to a FIFO whose
only reader is already closed, so that every write fails with EPIPE, as
when the SSH session behind `systemd-run --pipe` goes away mid-switch.
The switch must not panic (exit 101) and must exit 2 (only the
activation script fails), the activation script must not be killed by
SIGPIPE and newly added units must be started.

Assisted-by: omp (Claude Opus 5.5)
---
 nixos/tests/switch-test.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index db96ce42d35b..dcf4c1a2f0c5 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -836,6 +836,23 @@ in
               foo = "bar";
               qux = "baz";
             };
+
+            # Started by the switch and writing to stdout from the activation
+            # script, see the "closed output pipe" subtest.
+            brokenPipe.configuration = {
+              systemd.services.broken-pipe-test = {
+                wantedBy = [ "multi-user.target" ];
+                serviceConfig = {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecStart = "${pkgs.coreutils}/bin/true";
+                };
+              };
+              system.activationScripts.broken-pipe-test = ''
+                echo "writing to a closed pipe"
+                touch /run/broken-pipe-test-activation
+              '';
+            };
           };
       };
 
@@ -1038,6 +1055,19 @@ in
             "switch-to-configuration did not abort as expected, " + \
             f"probably it timed out instead (exit code: {exitcode}), 124 means timeout"
 
+      with subtest("closed output pipe"):
+          # Writes to fd 3 fail with EPIPE: fd 4, the FIFO's only reader, is closed.
+          # Pre-switch checks would fail on that and abort before stopping anything.
+          machine.succeed("rm -f /tmp/broken-pipe && mkfifo /tmp/broken-pipe")
+          (rc, _) = machine.execute(
+              "(exec 4<>/tmp/broken-pipe 3>/tmp/broken-pipe 4<&-; NIXOS_NO_CHECK=1 ${machine}/specialisation/brokenPipe/bin/switch-to-configuration test >&3 2>&3)"
+          )
+          # Not 101 (panic): only the activation script fails, as its echos fail.
+          assert rc == 2, f"expected exit code 2, got {rc}"
+          machine.succeed("test -e /run/broken-pipe-test-activation")
+          machine.succeed("systemctl is-active broken-pipe-test.service")
+          switch_to_specialisation("${machine}", "")
+
       with subtest("fstab mounts"):
           switch_to_specialisation("${machine}", "")
           # add a mountpoint
