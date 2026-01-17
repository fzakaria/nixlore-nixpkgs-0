From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.psc: init at 0.3.2
Date: Sat, 17 Jan 2026 20:29:39 +0000
Message-ID: <481141.patch.252e683fe151@nixpkgs.nixlore.dev>
In-Reply-To: <481141@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141/commits/252e683fe151aa4c729f7cd11030854c126cacc3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

psc is a ps utility with eBPF-powered insights and container context.
It provides information about processes, their open files, sockets,
and container associations using eBPF for efficient data collection.

The package is in linuxPackages because it generates vmlinux.h from
the kernel's BTF at build time for CO-RE eBPF compilation.

https://github.com/loresuso/psc
---
 nixos/tests/bpf.nix                    | 95 +++++++++++++++++++++++++-
 pkgs/by-name/bp/bpf2go/package.nix     |  2 +-
 pkgs/os-specific/linux/psc/default.nix | 68 ++++++++++++++++++
 pkgs/top-level/linux-kernels.nix       |  2 +
 4 files changed, 163 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/psc/default.nix

diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
index 63eaeea906e7..29fc2b4a13c2 100644
--- a/nixos/tests/bpf.nix
+++ b/nixos/tests/bpf.nix
@@ -1,16 +1,40 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "bpf";
   meta.maintainers = with lib.maintainers; [ martinetd ];
 
   nodes.machine =
-    { pkgs, ... }:
+    { pkgs, config, ... }:
     {
       programs.bcc.enable = true;
-      environment.systemPackages = with pkgs; [ bpftrace ];
+      environment.systemPackages = with pkgs; [
+        bpftrace
+        config.boot.kernelPackages.psc
+      ];
+
+      # Simple TCP server for testing psc socket visibility
+      systemd.services.tcp-test-server = {
+        description = "Simple TCP test server for psc testing";
+        wantedBy = [ "multi-user.target" ];
+        script = ''
+          ${pkgs.python3}/bin/python3 -c "
+          import socket
+          s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
+          s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
+          s.bind(('127.0.0.1', 9999))
+          s.listen(1)
+          print('Listening on port 9999', flush=True)
+          while True:
+              conn, addr = s.accept()
+              conn.close()
+          "
+        '';
+      };
     };
 
   testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
     ## bcc
     # syscount -d 1 stops 1s after probe started so is good for that
     print(machine.succeed("syscount -d 1"))
@@ -43,5 +67,70 @@
     # glibc includes
     print(machine.succeed("bpftrace -e '#include <errno.h>\n"
         "BEGIN { printf(\"ok %d\\n\", EINVAL); exit(); }'"))
+
+    ## psc - eBPF-powered process scanner
+    with subtest("psc basic functionality"):
+        # Show version
+        print(machine.succeed("psc version"))
+
+        # List available fields and presets
+        output = machine.succeed("psc fields")
+        print(output)
+        assert "process.pid" in output, "psc fields should list process.pid"
+        assert "socket" in output.lower(), "psc fields should list socket fields"
+
+        # Basic process listing - should show systemd (PID 1)
+        output = machine.succeed("psc --no-color")
+        print(output)
+        assert "systemd" in output, "psc should show systemd process"
+
+    with subtest("psc tree view"):
+        # Tree view shows process hierarchy
+        output = machine.succeed("psc --tree --no-color")
+        print(output)
+        assert "systemd" in output, "psc tree should show systemd"
+
+    with subtest("psc socket output"):
+        # Wait for our test server to be listening
+        machine.wait_for_unit("tcp-test-server.service")
+        machine.wait_for_open_port(9999)
+
+        # Show sockets - should see our test server
+        output = machine.succeed("psc -o sockets --no-color")
+        print("=== psc -o sockets output ===")
+        print(output)
+        # The socket output shows processes with their sockets
+        # Our python server should appear with port 9999
+        assert "python" in output.lower(), "psc -o sockets should show python process"
+
+        # Network preset (compact socket view)
+        output = machine.succeed("psc -o network --no-color")
+        print("=== psc -o network output ===")
+        print(output)
+
+    with subtest("psc file output"):
+        # Show open files
+        output = machine.succeed("psc -o files --no-color")
+        print("=== psc -o files output ===")
+        print(output)
+
+    with subtest("psc CEL filtering"):
+        # Filter for systemd process by name
+        output = machine.succeed("psc 'process.name == \"systemd\"' --no-color")
+        print("=== CEL filter for systemd ===")
+        print(output)
+        assert "systemd" in output, "CEL filter should find systemd"
+
+        # Filter for our test server using contains
+        output = machine.succeed("psc 'process.name.contains(\"python\")' --no-color")
+        print("=== CEL filter for python ===")
+        print(output)
+        assert "python" in output, "CEL filter should find python process"
+
+        # Filter by PID 1
+        output = machine.succeed("psc 'process.pid == 1' --no-color")
+        print("=== CEL filter for PID 1 ===")
+        print(output)
+        assert "systemd" in output, "CEL filter for PID 1 should show systemd"
   '';
 }
diff --git a/pkgs/by-name/bp/bpf2go/package.nix b/pkgs/by-name/bp/bpf2go/package.nix
index 0d67453ff004..2b065de847be 100644
--- a/pkgs/by-name/bp/bpf2go/package.nix
+++ b/pkgs/by-name/bp/bpf2go/package.nix
@@ -52,7 +52,7 @@ buildGoModule rec {
     homepage = "https://github.com/cilium/ebpf";
     changelog = "https://github.com/cilium/ebpf/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ philiptaron ];
     mainProgram = "bpf2go";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/os-specific/linux/psc/default.nix b/pkgs/os-specific/linux/psc/default.nix
new file mode 100644
index 000000000000..968cbe487a63
--- /dev/null
+++ b/pkgs/os-specific/linux/psc/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  kernel,
+  bpftools,
+  bpf2go,
+  clang,
+  libbpf,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "psc";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "loresuso";
+    repo = "psc";
+    rev = "v${version}";
+    hash = "sha256-D0Jy+2e7BjxZe3vFl0iR4a1fo/YOA1FfTyEusKjDraw=";
+  };
+
+  vendorHash = "sha256-fUdbCgek1msYm+VUj8DZQE/jnwlQ8jAz712h5RhJuy0=";
+
+  nativeBuildInputs = [
+    clang
+    bpftools
+    bpf2go
+  ];
+
+  # eBPF compilation doesn't support -fzero-call-used-regs
+  hardeningDisable = [ "zerocallusedregs" ];
+
+  postPatch = ''
+    # Generate vmlinux.h from kernel BTF
+    bpftool btf dump file ${kernel.dev}/vmlinux format c > bpf/vmlinux.h
+  '';
+
+  preBuild = ''
+    # Generate eBPF Go bindings using bpf2go
+    bpf2go -go-package main -cc clang -no-strip -target bpfel \
+      -cflags "-O2 -g -Wall -I${libbpf}/include" tasks bpf/tasks.c
+    bpf2go -go-package main -cc clang -no-strip -target bpfel \
+      -cflags "-O2 -g -Wall -I${libbpf}/include" files bpf/files.c
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/loresuso/psc/cmd.Version=${version}"
+    "-X=github.com/loresuso/psc/cmd.Commit=${src.rev}"
+    "-X=github.com/loresuso/psc/cmd.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) bpf;
+  };
+
+  meta = {
+    description = "The ps utility, with an eBPF twist and container context";
+    homepage = "https://github.com/loresuso/psc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philiptaron ];
+    mainProgram = "psc";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 96a9f223aa00..b12bbf27473a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -500,6 +500,8 @@ in
 
         ply = callPackage ../os-specific/linux/ply { };
 
+        psc = callPackage ../os-specific/linux/psc { };
+
         r8125 = callPackage ../os-specific/linux/r8125 { };
 
         r8168 = callPackage ../os-specific/linux/r8168 { };
