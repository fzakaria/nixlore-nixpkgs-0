From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualisation/qemu-vm: expose startVM as virtualiation.runner
Date: Mon, 18 Aug 2025 12:35:31 +0000
Message-ID: <434722.patch.f0377e55eaa5@nixpkgs.nixlore.dev>
In-Reply-To: <434722@nixpkgs.nixlore.dev>
References: <434722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434722/commits/f0377e55eaa5016433e8c16d1b96c89a2e512004
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system.build.vm currently embeds `startVM` but does not expose it to
the module system. This can make it considerably harder than necessary
to customize system.build.vm with i.e. code to create and destroy
additional resources on the host system, without vendoring all of
startVM.

While introducing a custom system.build attribute might be a solution
in some cases, much of the surrounding eco-system assumes VMs to be
runnable via system.build.vm. Adhering to that convention allows one
to run i.e. NixOS VM tests with a customized system.build.vm.

preVM/postVM attributes akin to pkgs.runInLinuxVM, etc were considered
as an alternative, but would either provide suboptimal UX or require
more code changes in a anready convoluted NixOS module.

This change should be a noop whenever one does not explicitly set
system.build.vm to something other than the default. It supports
the later by allowing e.g.:

     system.build.vm = cfg.hostPkgs.writeScript "run-nixos-vm"
        ''
          ${customDiskSetup}
          ${cfg.runner}
          ${customDiskTeardown}
        '';
---
 nixos/modules/virtualisation/qemu-vm.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 0832ca937d32..eb59cd29b577 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -115,7 +115,7 @@ let
   drivesCmdLine = drives: concatStringsSep "\\\n    " (imap1 driveCmdline drives);
 
   # Shell script to start the VM.
-  startVM = ''
+  runner = hostPkgs.writeScript "run-nixos-vm" ''
     #! ${hostPkgs.runtimeShell}
 
     export PATH=${makeBinPath [ hostPkgs.coreutils ]}''${PATH:+:}$PATH
@@ -1101,6 +1101,17 @@ in
       '';
     };
 
+    virtualisation.runner = mkOption {
+      type = types.package;
+      default = runner;
+      description = ''
+        Shell script that `system.build.vm` executes to start the VM.
+        Exposed read-only to allow i.e. wrapping it in a customized
+        `system.build.vm`.
+      '';
+      readOnly = true;
+    };
+
   };
 
   config = {
@@ -1422,7 +1433,7 @@ in
         ''
           mkdir -p $out/bin
           ln -s ${config.system.build.toplevel} $out/system
-          ln -s ${hostPkgs.writeScript "run-nixos-vm" startVM} $out/bin/run-${config.system.name}-vm
+          ln -s ${cfg.runner} $out/bin/run-${config.system.name}-vm
         '';
 
     # When building a regular system configuration, override whatever
