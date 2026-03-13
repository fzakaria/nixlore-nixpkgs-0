From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Fri, 13 Mar 2026 14:51:22 +0000
Message-ID: <499574.patch.ae21382ad4e8@nixpkgs.nixlore.dev>
In-Reply-To: <499574@nixpkgs.nixlore.dev>
References: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574/commits/ae21382ad4e82211d139055591fd6b6ce847005b
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This switches the `nixos-container` Perl script to use the
`machinectl` and `systemd-run` programs for entering into a root-shell
on the container, or executing a command in the container
respectively.

The previous approach using `nsenter` causes issues with stuck state
in the `systemd-machined` daemon, as this creates processes in the
container's namespace but that are outside of the container's scope.
This can then prevent a container from being restarted, as it is being
prevented from re-registering with machined until the respective
orphaned `nsenter` processes are manually terminated.

Using `machinectl shell` for getting a root shell, and `systemd-run
--wait` for executing commands within the container does not suffer
from these issues. For instance, when a long running command gets
interrupted by a container restart, a `systemd-run` backed
`nixos-container run` will exit with the following error (albeit with
an exit status of 0; regular process exit statuses will be forwarded
to the `nixos-container run` invocation):

    $ sudo nixos-container run <name> -- sleep 300
    Bus call failed due to connection problems. Trying to reconnect...
    Failed to re-add reference to unit: Transport endpoint is not connected

    (Process exits with status 0)

Similarly, a root-shell opened using `machinectl shell` will simply
terminate:

    $ sudo nixos-container root-login <name>

    [root@<name>:~]#

    (Process exits with status 0)

This seems strictly better than the prior approach and would resolve
the issues reported in [1].

[1]: https://github.com/NixOS/nixpkgs/issues/43652
---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index c23a90e4f870..592382890167 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -380,14 +380,6 @@ sub restartContainer {
     startContainer;
 }
 
-# Run a command in the container.
-sub runInContainer {
-    my @args = @_;
-    my $leader = getLeader;
-    exec($nsenter, "--all", "-t", $leader, "--", @args);
-    die "cannot run ‘nsenter’: $!\n";
-}
-
 sub evalAttribute {
     my ($attribute, $nixosF, $nixosConfigF, $extraArgs) = @_;
     run [
@@ -520,14 +512,14 @@ elsif ($action eq "login") {
 }
 
 elsif ($action eq "root-login") {
-    runInContainer("@su@", "root", "-l");
+    exec("machinectl", "shell", "-q", "--", "root@" . $containerName);
 }
 
 elsif ($action eq "run") {
     shift @ARGV; shift @ARGV;
     # Escape command.
     my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV);
-    runInContainer("@su@", "root", "-l", "-c", "exec " . $s);
+    exec("systemd-run", "--quiet", "--pipe", "--wait", "-M", $containerName, "/bin/sh", "-l", "-c", $s);
 }
 
 elsif ($action eq "show-ip") {
