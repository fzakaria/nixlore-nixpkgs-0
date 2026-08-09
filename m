From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: use `systemd-run` to provide `root-login` and `run`
Date: Sun, 09 Aug 2026 15:19:37 +0000
Message-ID: <550825.patch.ee1b2373905e@nixpkgs.nixlore.dev>
In-Reply-To: <550825@nixpkgs.nixlore.dev>
References: <550825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550825/commits/ee1b2373905eccaf9959ed8f4add4917cdb58047
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nixos-container uses `nsenter` to implement "root-login" and
"run" command. This however does cause the `su` process launched to have
the parent being the `nsenter` process. This means that the launched
process has PPID of 0 and thus it is not in the process tree of the init
process inside the container.

When the container is tearing down by `nixos-container stop`, the child
process is killed but the nsenter'ed process is not, causing the tearing
down process to freeze.

Use `systemd-run` to execute the shell so systemd is aware of the running
process.
---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 13 +++++--------
 pkgs/by-name/ni/nixos-container/package.nix        |  5 +----
 2 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index c23a90e4f870..d30955a01c86 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -14,9 +14,6 @@ use IPC::Run 'run';
 # 25.11pre-git.
 my $nixpkgsLib = "@lib@";
 
-my $nsenter = "@util-linux@/bin/nsenter";
-my $su = "@su@";
-
 my $configurationDirectory = "@configurationDirectory@";
 my $stateDirectory = "@stateDirectory@";
 
@@ -383,9 +380,9 @@ sub restartContainer {
 # Run a command in the container.
 sub runInContainer {
     my @args = @_;
-    my $leader = getLeader;
-    exec($nsenter, "--all", "-t", $leader, "--", @args);
-    die "cannot run ‘nsenter’: $!\n";
+    exec("systemd-run", "--machine", "root\@$containerName",
+        "--quiet", "--wait", "--collect", "--pipe", "--pty", "--", @args);
+    die "cannot run ‘systemd-run’: $!\n";
 }
 
 sub evalAttribute {
@@ -520,14 +517,14 @@ elsif ($action eq "login") {
 }
 
 elsif ($action eq "root-login") {
-    runInContainer("@su@", "root", "-l");
+    runInContainer("/bin/sh", "-l");
 }
 
 elsif ($action eq "run") {
     shift @ARGV; shift @ARGV;
     # Escape command.
     my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV);
-    runInContainer("@su@", "root", "-l", "-c", "exec " . $s);
+    runInContainer("/bin/sh", "-l", "-c", "exec " . $s);
 }
 
 elsif ($action eq "show-ip") {
diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
index cd6da383696b..3d9009e273d3 100644
--- a/pkgs/by-name/ni/nixos-container/package.nix
+++ b/pkgs/by-name/ni/nixos-container/package.nix
@@ -1,8 +1,6 @@
 {
   replaceVarsWith,
   perl,
-  shadow,
-  util-linux,
   installShellFiles,
   configurationDirectory ? "/etc/nixos-containers",
   stateDirectory ? "/var/lib/nixos-containers",
@@ -20,10 +18,9 @@ replaceVarsWith {
       p.FileSlurp
       p.IPCRun
     ]);
-    su = "${shadow.su}/bin/su";
     lib = "${path + "/lib"}";
 
-    inherit configurationDirectory stateDirectory util-linux;
+    inherit configurationDirectory stateDirectory;
   };
 
   passthru = {
