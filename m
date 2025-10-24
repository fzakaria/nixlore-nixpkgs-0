From: "skribbles32@gmail.com" <skribbles32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add more Limine Nix options and clarify Python variable name
Date: Fri, 24 Oct 2025 10:02:04 +0000
Message-ID: <455188.patch.4e3c77c9924a@nixpkgs.nixlore.dev>
In-Reply-To: <455188@nixpkgs.nixlore.dev>
References: <455188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455188/commits/4e3c77c9924af62c76fcd12f181398fc2f03f49d
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options:

- `boot.loader.limine.enableDefaultSpecialisation` defaults to `true` -
`boot.loader.limine.groupSpecialisations` defaults to `false` -
`boot.loader.limine.createUnnecessarySubmenus` defaults to `true`

Those default values ensure backward-compatibility.

Python variable name change:

- '`special`' -> '`expanded`': Changed for clarity, matching the terminology used by [Limine
documentation.](https://github.com/limine-bootloader/limine/blob/v10.x/CONFIG.md#menu-entries-and-sub-entries)
---
 .../boot/loader/limine/limine-install.py      | 38 +++++++++++++------
 .../system/boot/loader/limine/limine.nix      | 37 ++++++++++++++++++
 2 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index f4a4245f141c..3f92a41d39a8 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -311,13 +311,12 @@ def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
     return entry
 
 
-def generate_config_entry(profile: str, gen: str, special: bool) -> str:
+def generate_config_entry(depth: int, multiple_gens: bool, profile: str, gen: str, expanded: bool) -> str:
     time = datetime.datetime.fromtimestamp(os.stat(get_system_path(profile,gen), follow_symlinks=False).st_mtime).strftime("%F %H:%M:%S")
     boot_json = json.load(open(os.path.join(get_system_path(profile, gen), 'boot.json'), 'r'))
     boot_spec = bootjson_to_bootspec(boot_json)
 
     specialisation_list = boot_spec.specialisations.items()
-    depth = 2
     entry = ""
 
     # Xen, if configured, should be listed first for each generation
@@ -328,14 +327,21 @@ def generate_config_entry(profile: str, gen: str, special: bool) -> str:
         entry += xen_config_entry(2, boot_spec, xen_version, gen, time, False)
 
     if len(specialisation_list) > 0:
-        depth += 1
-        entry += '/' * (depth-1)
+        if multiple_gens:
+            depth += 1
+            entry += '/' * (depth-1)
+
+            if expanded:
+                entry += '+'
 
-        if special:
-            entry += '+'
+            entry += f'Generation {gen}' + '\n'
 
-        entry += f'Generation {gen}' + '\n'
-        entry += config_entry(depth, boot_spec, f'Default', str(time))
+        if config("enableDefaultSpecialisation"):
+            entry += config_entry(depth, boot_spec, f'Default', str(time))
+            if config("groupSpecialisations"):
+                depth += 1
+                entry += '/' * (depth-1)
+                entry += f'Specialisations' + '\n'
     else:
         entry += config_entry(depth, boot_spec, f'Generation {gen}', str(time))
 
@@ -480,14 +486,24 @@ def install_bootloader() -> None:
         # NixOS boot entries start here
     ''')
 
+    createUnnecessarySubmenus = config("createUnnecessarySubmenus")
+
+    depth = 0
+
+    if len(profiles) > 1 or createUnnecessarySubmenus:
+        depth += 1
+
     for (profile, gens) in profiles:
-        group_name = 'default profile' if profile == 'system' else f"profile '{profile}'"
-        config_file += f'/+NixOS {group_name}\n'
+        if len(profiles) > 1 or concreateUnnecessarySubmenus:
+            group_name = 'default profile' if profile == 'system' else f"profile '{profile}'"
+            config_file += f'/+NixOS {group_name}\n'
 
         isFirst = True
 
+        multiple_gens = len(gens) > 1 or createUnnecessarySubmenus
+
         for gen in sorted(gens, key=lambda x: x, reverse=True):
-            config_file += generate_config_entry(profile, gen, isFirst)
+            config_file += generate_config_entry(depth, multiple_gens, profile, gen, isFirst)
             isFirst = False
 
     config_file_path = os.path.join(limine_install_dir, 'limine.conf')
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 0c38e92f96a7..96ab412fb3d5 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -26,6 +26,9 @@ let
       enrollConfig = cfg.enrollConfig;
       style = cfg.style;
       maxGenerations = if cfg.maxGenerations == null then 0 else cfg.maxGenerations;
+      enableDefaultSpecialisation = cfg.enableDefaultSpecialisation;
+      groupSpecialisations = cfg.groupSpecialisations;
+      createUnnecessarySubmenus = cfg.createUnnecessarySubmenus;
       hostArchitecture = pkgs.stdenv.hostPlatform.parsed.cpu;
       timeout = if config.boot.loader.timeout != null then config.boot.loader.timeout else 10;
       enableEditor = cfg.enableEditor;
@@ -74,6 +77,40 @@ in
       '';
     };
 
+    enableDefaultSpecialisation = lib.mkOption {
+      default = true;
+      example = false;
+      type = lib.types.bool;
+      description = ''
+        Whether to list the default specialisation in the boot
+        menu. Nice if you want all listed specialisations to be named.
+        If there are no non-default specialisations, the default will
+        show regardless of this setting.
+      '';
+    };
+
+    groupSpecialisations = lib.mkOption {
+      default = false;
+      example = true;
+      type = lib.types.bool;
+      description = ''
+        If enabled, groups all specialisations under a submenu in the
+        boot menu, separate from the default specialisation.
+        Doesn't change anything if `boot.loader.limine.enableDefaultSpecialisation = false`.
+        Good to keep menus compact with many specialisations.
+      '';
+    };
+
+    createUnnecessarySubmenus = lib.mkOption {
+      default = true;
+      example = false;
+      type = lib.types.bool;
+      description = ''
+        When enabled, submenus are created for profiles and generations even if there is only one profile/generation.
+        If there are multiples profiles, and multiple generations, there will be no difference to the boot menu with this enabled.
+      '';
+    };
+
     extraConfig = lib.mkOption {
       default = "";
       type = lib.types.lines;
