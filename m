From: "Floris-Andrei Stoica-Marcu" <floris.stoica@frisbo.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-container: add bind, caps and extra-flags for imperative containers
Date: Sun, 11 Jan 2026 00:50:11 +0000
Message-ID: <478888.patch.e7d317e15b8a@nixpkgs.nixlore.dev>
In-Reply-To: <478888@nixpkgs.nixlore.dev>
References: <478888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478888/commits/e7d317e15b8a4785e9ef135b66437cf7a12b2342
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ability to add extra nspawn flags when creating an imperative container.
Also add friendlier options for usual flags (bind, bind-ro, caps).
---
 nixos/tests/containers-imperative.nix         | 33 ++++++++++++++
 .../ni/nixos-container/nixos-container.pl     | 45 +++++++++++++++++++
 2 files changed, 78 insertions(+)

diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index eb36ce9df60d..2b8704724795 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -172,6 +172,39 @@
           )
           machine.succeed("nixos-container destroy tmpfiles")
 
+      with subtest("Test bind mounts"):
+          machine.succeed("mkdir -p /bind-test")
+          machine.succeed("echo 'test data' > /bind-test/file.txt")
+          machine.succeed("nixos-container create bindtest --bind /bind-test:/tmp/bind")
+          machine.succeed("nixos-container start bindtest")
+          # Create the bind mount target directory in the container
+          machine.succeed("nixos-container run bindtest -- mkdir -p /tmp/bind")
+          # Check that the file is accessible in the container
+          assert "test data" in machine.succeed("nixos-container run bindtest -- cat /tmp/bind/file.txt")
+          # Modify the file from inside the container
+          machine.succeed("nixos-container run bindtest -- sh -c 'echo modified > /tmp/bind/file.txt'")
+          # Check that the change is reflected on the host
+          assert "modified" in machine.succeed("cat /bind-test/file.txt")
+          machine.succeed("nixos-container destroy bindtest")
+
+      with subtest("Test bind mounts with extra flags"):
+          machine.succeed("mkdir -p /bind-test-rw")
+          machine.succeed("echo 'rw data' > /bind-test-rw/file.txt")
+          machine.succeed("mkdir -p /bind-test-ro")
+          machine.succeed("echo 'ro data' > /bind-test-ro/file.txt")
+          machine.succeed("nixos-container create bindtest2 --bind /bind-test-rw:/tmp/bind-rw --extra-flags='--bind-ro /bind-test-ro:/tmp/bind-ro'")
+          machine.succeed("nixos-container start bindtest2")
+          # Create the bind mount target directories in the container
+          machine.succeed("nixos-container run bindtest2 -- mkdir -p /tmp/bind-rw /tmp/bind-ro")
+          # Check that the rw file is accessible and modifiable
+          assert "rw data" in machine.succeed("nixos-container run bindtest2 -- cat /tmp/bind-rw/file.txt")
+          machine.succeed("nixos-container run bindtest2 -- sh -c 'echo modified-rw > /tmp/bind-rw/file.txt'")
+          assert "modified-rw" in machine.succeed("cat /bind-test-rw/file.txt")
+          # Check that the ro file is accessible but not modifiable
+          assert "ro data" in machine.succeed("nixos-container run bindtest2 -- cat /tmp/bind-ro/file.txt")
+          machine.fail("nixos-container run bindtest2 -- sh -c 'echo should-fail > /tmp/bind-ro/file.txt'")
+          machine.succeed("nixos-container destroy bindtest2")
+
       with subtest("Execute commands via the root shell"):
           assert "Linux" in machine.succeed(f"nixos-container run {id1} -- uname")
 
diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index 9cc5176b4f44..a01eba0f5307 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -43,6 +43,12 @@ Usage: nixos-container list
          [--port <port>]
          [--host-address <string>]
          [--local-address <string>]
+          [--bind <host_path>:<container_path>]
+          [--bind-ro <host_path>:<container_path>]
+          [--system-call-filter <filter>]
+          [--capability <cap>]
+          [--drop-capability <cap>]
+          [--extra-flags <string>]
        nixos-container destroy <container-name>
        nixos-container restart <container-name>
        nixos-container start <container-name>
@@ -77,6 +83,14 @@ my $localAddress;
 my $flake;
 my $flakeAttr = "container";
 
+my $extraFlags;
+
+my @binds;
+my @bindRos;
+my @systemCallFilters;
+my @capabilities;
+my @dropCapabilities;
+
 # Nix passthru flags.
 my @nixFlags;
 my @nixFlags2;
@@ -107,6 +121,12 @@ GetOptions(
     "host-address=s" => \$hostAddress,
     "local-address=s" => \$localAddress,
     "flake=s" => \$flake,
+    "bind=s" => \@binds,
+    "bind-ro=s" => \@bindRos,
+    "system-call-filter=s" => \@systemCallFilters,
+    "capability=s" => \@capabilities,
+    "drop-capability=s" => \@dropCapabilities,
+    "extra-flags=s" => \$extraFlags,
     # Nix passthru options.
     "log-format=s" => \&copyNixFlags1,
     "option=s{2}" => \&copyNixFlags2,
@@ -265,6 +285,31 @@ if ($action eq "create") {
     push @conf, "HOST_PORT=$port\n";
     push @conf, "AUTO_START=$autoStart\n";
     push @conf, "FLAKE=$flake\n" if defined $flake;
+
+    my @extraFlags;
+    foreach my $bind (@binds) {
+        push @extraFlags, "--bind=$bind";
+    }
+    foreach my $bindRo (@bindRos) {
+        push @extraFlags, "--bind-ro=$bindRo";
+    }
+    foreach my $filter (@systemCallFilters) {
+        push @extraFlags, "--system-call-filter=$filter";
+    }
+    foreach my $cap (@capabilities) {
+        push @extraFlags, "--capability=$cap";
+    }
+    foreach my $dropCap (@dropCapabilities) {
+        push @extraFlags, "--drop-capability=$dropCap";
+    }
+    if (defined $extraFlags) {
+       push @extraFlags, split(/\s+/, $extraFlags);
+    }
+    if (@extraFlags) {
+       my $flags = join(' ', @extraFlags);
+       push @conf, "EXTRA_NSPAWN_FLAGS=$flags\n";
+    }
+
     write_file($confFile, \@conf);
 
     close($lock);
