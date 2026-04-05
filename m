From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: pass distroName using JSON
Date: Sun, 05 Apr 2026 12:28:23 +0000
Message-ID: <506929.patch.3a8c4e697ca1@nixpkgs.nixlore.dev>
In-Reply-To: <506929@nixpkgs.nixlore.dev>
References: <506929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506929/commits/3a8c4e697ca1d22a8f5fd017a4ad8b96f6d42607
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/limine/limine-install.py | 8 ++++----
 nixos/modules/system/boot/loader/limine/limine.nix        | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 8686f0dfec3c..2d8e8b5741de 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -491,13 +491,13 @@ def install_bootloader() -> None:
     config_file += option_from_config('term_margin', ['style', 'graphicalTerminal', 'margin'])
     config_file += option_from_config('term_margin_gradient', ['style', 'graphicalTerminal', 'marginGradient'])
 
-    config_file += textwrap.dedent('''
-        # @distroName@ boot entries start here
+    config_file += textwrap.dedent(f'''
+        # {config('distroName')} boot entries start here
     ''')
 
     for (profile, gens) in profiles:
         group_name = 'default profile' if profile == 'system' else f"profile '{profile}'"
-        config_file += f'/+@distroName@ {group_name}\n'
+        config_file += f'/+{config('distroName')} {group_name}\n'
 
         isFirst = True
 
@@ -506,7 +506,7 @@ def install_bootloader() -> None:
             isFirst = False
 
     config_file_path = os.path.join(limine_install_dir, 'limine.conf')
-    config_file += '\n# @distroName@ boot entries end here\n\n'
+    config_file += f'\n# {config('distroName')} boot entries end here\n\n'
 
     config_file += str(config('extraEntries'))
 
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index e5431023e519..0cc217f537b9 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -9,6 +9,7 @@ let
   efi = config.boot.loader.efi;
   limineInstallConfig = pkgs.writeText "limine-install.json" (
     builtins.toJSON {
+      inherit (config.system.nixos) distroName;
       nixPath = config.nix.package;
       efiBootMgrPath = pkgs.efibootmgr;
       liminePath = cfg.package;
@@ -432,7 +433,6 @@ in
           replacements = {
             python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
             configPath = limineInstallConfig;
-            inherit (config.system.nixos) distroName;
           };
         };
       };
