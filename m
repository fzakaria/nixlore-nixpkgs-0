From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: show config.system.nixos.distroName value in menu
Date: Sat, 04 Apr 2026 08:24:45 +0000
Message-ID: <506539.patch.450c46303fa3@nixpkgs.nixlore.dev>
In-Reply-To: <506539@nixpkgs.nixlore.dev>
References: <506539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506539/commits/450c46303fa324deb90009420af896ef34b64598
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the entry section always shows "NixOS".
Now it would show the value configured in config.system.nixos.distroName.
---
 .../boot/loader/limine/limine-install.py      |  6 ++--
 .../system/boot/loader/limine/limine.nix      |  1 +
 nixos/tests/limine/default.nix                |  1 +
 nixos/tests/limine/distroName.nix             | 30 +++++++++++++++++++
 4 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/limine/distroName.nix

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 15a0c3a7383a..8686f0dfec3c 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -492,12 +492,12 @@ def install_bootloader() -> None:
     config_file += option_from_config('term_margin_gradient', ['style', 'graphicalTerminal', 'marginGradient'])
 
     config_file += textwrap.dedent('''
-        # NixOS boot entries start here
+        # @distroName@ boot entries start here
     ''')
 
     for (profile, gens) in profiles:
         group_name = 'default profile' if profile == 'system' else f"profile '{profile}'"
-        config_file += f'/+NixOS {group_name}\n'
+        config_file += f'/+@distroName@ {group_name}\n'
 
         isFirst = True
 
@@ -506,7 +506,7 @@ def install_bootloader() -> None:
             isFirst = False
 
     config_file_path = os.path.join(limine_install_dir, 'limine.conf')
-    config_file += '\n# NixOS boot entries end here\n\n'
+    config_file += '\n# @distroName@ boot entries end here\n\n'
 
     config_file += str(config('extraEntries'))
 
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 52585e1cf02c..e5431023e519 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -432,6 +432,7 @@ in
           replacements = {
             python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
             configPath = limineInstallConfig;
+            inherit (config.system.nixos) distroName;
           };
         };
       };
diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index 6923fb4de62b..fd7a583f09c6 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -8,4 +8,5 @@
   secureBoot = runTest ./secure-boot.nix;
   specialisations = runTest ./specialisations.nix;
   uefi = runTest ./uefi.nix;
+  distroName = runTest ./distroName.nix;
 }
diff --git a/nixos/tests/limine/distroName.nix b/nixos/tests/limine/distroName.nix
new file mode 100644
index 000000000000..f1f91f98fd49
--- /dev/null
+++ b/nixos/tests/limine/distroName.nix
@@ -0,0 +1,30 @@
+{ pkgs, ... }:
+{
+  name = "distroName";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.efi.canTouchEfiVariables = true;
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.timeout = 0;
+
+      system.nixos.distroName = "BestDistroEver";
+    };
+
+  testScript = /* python */ ''
+    machine.start()
+    with subtest('Machine boots correctly'):
+      machine.wait_for_unit('multi-user.target')
+
+    machine.succeed("grep \"BestDistroEver\" /boot/limine/limine.conf")
+    machine.fail("grep \"NixOS\" /boot/limine/limine.conf")
+  '';
+}
