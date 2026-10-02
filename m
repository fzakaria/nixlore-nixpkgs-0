From: "Gruvery.Systems" <dg@gruvery.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: add stable current-system entry
Date: Fri, 02 Oct 2026 00:45:47 +0000
Message-ID: <569250.patch.009a9b0941ad@nixpkgs.nixlore.dev>
In-Reply-To: <569250@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250/commits/009a9b0941ad24cadbd268c86a9ece2d06e0cc92
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../boot/loader/limine/limine-install.py      | 74 +++++++++++++----
 nixos/tests/limine/default.nix                |  1 +
 nixos/tests/limine/stable-entry.nix           | 79 +++++++++++++++++++
 3 files changed, 140 insertions(+), 14 deletions(-)
 create mode 100644 nixos/tests/limine/stable-entry.nix

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 3af96f2be301..a61c35901879 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -48,6 +48,7 @@ libc = CDLL("libc.so.6")
 limine_install_dir: Optional[str] = None
 can_use_direct_paths = False
 paths: Dict[str, bool] = {}
+entry_payloads: dict[str, str] = {}
 
 
 def config(*path: str) -> Optional[Any]:
@@ -312,10 +313,11 @@ def xen_config_entry(
     return entry
 
 
-def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
-    entry = "/" * levels + label + "\n"
-    entry += "protocol: linux\n"
-    entry += f"comment: {bootspec.label}, built on {time}\n"
+def config_entry_payload(bootspec: BootSpec, label: str) -> str:
+    if bootspec.toplevel in entry_payloads:
+        return entry_payloads[bootspec.toplevel]
+
+    entry = "protocol: linux\n"
     entry += "kernel_path: " + get_kernel_uri(bootspec.kernel) + "\n"
     entry += (
         "cmdline: "
@@ -362,10 +364,32 @@ def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
             entry += "module_path: " + get_kernel_uri(initrd_secrets_path) + "\n"
 
         os.umask(old_umask)
+    entry_payloads[bootspec.toplevel] = entry
+    return entry
+
+
+def config_entry(
+    levels: int,
+    bootspec: BootSpec,
+    label: str,
+    time: str | None,
+    generation: str | None = None,
+) -> str:
+    entry = "/" * levels + label + "\n"
+    entry += "comment: "
+    if generation is not None:
+        entry += generation + ", "
+    entry += bootspec.label
+    if time is not None:
+        entry += f", built on {time}"
+    entry += "\n"
+    entry += config_entry_payload(bootspec, label)
     return entry
 
 
-def generate_config_entry(profile: str, gen: str, special: bool) -> str:
+def generate_config_entry(
+    profile: str, gen: str, special: bool, current_system: str
+) -> Tuple[str, List[Tuple[str, str]]]:
     time = datetime.datetime.fromtimestamp(
         os.stat(get_system_path(profile, gen), follow_symlinks=False).st_mtime
     ).strftime("%F %H:%M:%S")
@@ -374,6 +398,13 @@ def generate_config_entry(profile: str, gen: str, special: bool) -> str:
     )
     boot_spec = bootjson_to_bootspec(boot_json)
 
+    current_entries = []
+    generation = f"Generation {gen}"
+    if profile != "system":
+        generation += f" (profile '{profile}')"
+    if boot_spec.toplevel == current_system:
+        current_entries.append((generation, time))
+
     specialisation_list = boot_spec.specialisations.items()
     depth = 2
     entry = ""
@@ -399,8 +430,10 @@ def generate_config_entry(profile: str, gen: str, special: bool) -> str:
 
     for spec, spec_boot_spec in specialisation_list:
         entry += config_entry(depth, spec_boot_spec, f"{spec}", str(time))
+        if spec_boot_spec.toplevel == current_system:
+            current_entries.append((f"{generation} (specialisation '{spec}')", time))
 
-    return entry
+    return entry, current_entries
 
 
 def find_disk_device(part: str) -> str:
@@ -550,11 +583,10 @@ def install_bootloader() -> None:
     hash_mismatch_panic = bool_to_yes_no(config("panicOnChecksumMismatch"))
     graphics = bool_to_yes_no(config("style", "graphicalTerminal", "enable"))
 
-    last_gen = get_gens()[-1]
-    last_gen_json = json.load(
-        open(os.path.join(get_system_path("system", last_gen), "boot.json"), "r")
-    )
-    last_gen_boot_spec = bootjson_to_bootspec(last_gen_json)
+    current_system = sys.argv[1]
+    with open(os.path.join(current_system, "boot.json"), "r") as file:
+        current_system_json = json.load(file)
+    current_system_boot_spec = bootjson_to_bootspec(current_system_json)
 
     config_file = str(config("extraConfig")) + "\n"
     config_file += textwrap.dedent(f"""
@@ -562,7 +594,7 @@ def install_bootloader() -> None:
         editor_enabled: {editor_enabled}
         hash_mismatch_panic: {hash_mismatch_panic}
         graphics: {graphics}
-        default_entry: {3 if len(last_gen_boot_spec.specialisations.items()) > 0 else 2}
+        default_entry: 1
     """)
 
     for wallpaper in config("style", "wallpapers"):
@@ -627,18 +659,32 @@ def install_bootloader() -> None:
         # {config("distroName")} boot entries start here
     """)
 
+    config_header = config_file
+    config_file = ""
+    current_entries = []
     for profile, gens in profiles:
         group_name = (
-            "default profile" if profile == "system" else f"profile '{profile}'"
+            "generations" if profile == "system" else f"profile '{profile}'"
         )
         config_file += f"/+{config('distroName')} {group_name}\n"
 
         isFirst = True
 
         for gen in sorted(gens, key=lambda x: x, reverse=True):
-            config_file += generate_config_entry(profile, gen, isFirst)
+            entry, matches = generate_config_entry(
+                profile, gen, isFirst, current_system_boot_spec.toplevel
+            )
+            config_file += entry
+            current_entries += matches
             isFirst = False
 
+    # Only describe a generation when the installer target has a unique match.
+    generation, time = current_entries[0] if len(current_entries) == 1 else (None, None)
+    config_header += config_entry(
+        1, current_system_boot_spec, str(config("distroName")), time, generation
+    )
+    config_file = config_header + config_file
+
     config_file_path = os.path.join(limine_install_dir, "limine.conf")
     config_file += f"\n# {config('distroName')} boot entries end here\n\n"
 
diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index dc3bfdcae30c..034fccd23a21 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -7,6 +7,7 @@
   checksum = runTest ./checksum.nix;
   secureBoot = runTest ./secure-boot.nix;
   specialisations = runTest ./specialisations.nix;
+  stableEntry = runTest ./stable-entry.nix;
   uefi = runTest ./uefi.nix;
   distroName = runTest ./distroName.nix;
 }
diff --git a/nixos/tests/limine/stable-entry.nix b/nixos/tests/limine/stable-entry.nix
new file mode 100644
index 000000000000..4b959e07b4ad
--- /dev/null
+++ b/nixos/tests/limine/stable-entry.nix
@@ -0,0 +1,79 @@
+{ pkgs, ... }:
+{
+  name = "stableEntry";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+      virtualisation.efi.keepVariables = true;
+
+      boot.loader.efi.canTouchEfiVariables = true;
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.limine.extraConfig = "remember_last_entry: yes";
+      boot.loader.timeout = 0;
+      nix.enable = true;
+
+      specialisation.updated.configuration = {
+        environment.etc."stable-current-marker".text = "updated";
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      originalSystem = nodes.machine.system.build.toplevel;
+      updatedSystem = nodes.machine.specialisation.updated.configuration.system.build.toplevel;
+    in
+    ''
+      def menu_entry(title):
+        config = machine.succeed("cat /boot/limine/limine.conf")
+        return config.split(f"\n{title}\n", 1)[1].split("\n/", 1)[0]
+
+      machine.start(allow_reboot=True)
+      with subtest('Machine boots correctly'):
+        machine.wait_for_unit('multi-user.target')
+
+      with subtest('A stable current-system entry is generated'):
+        machine.succeed("grep -x '/NixOS' /boot/limine/limine.conf")
+        machine.succeed("grep -x '/+NixOS generations' /boot/limine/limine.conf")
+        machine.succeed("grep -x 'default_entry: 1' /boot/limine/limine.conf")
+        machine.succeed("grep -A8 -x '/NixOS' /boot/limine/limine.conf | grep -F 'init=${originalSystem}/init'")
+        generation = machine.succeed("readlink /nix/var/nix/profiles/system").strip().rsplit("-", 2)[1]
+        generation_comment = menu_entry("///Default").splitlines()[0].removeprefix("comment: ")
+        assert menu_entry("/NixOS").splitlines()[0] == f"comment: Generation {generation}, {generation_comment}"
+
+      with subtest('The stable entry follows the configuration being installed'):
+        machine.succeed("${updatedSystem}/bin/switch-to-configuration boot")
+        machine.succeed("grep -A8 -x '/NixOS' /boot/limine/limine.conf | grep -F 'init=${updatedSystem}/init'")
+        machine.succeed("grep -x '/+NixOS generations' /boot/limine/limine.conf")
+        specialisation_comment = menu_entry("///updated").splitlines()[0].removeprefix("comment: ")
+        assert menu_entry("/NixOS").splitlines()[0] == f"comment: Generation {generation} (specialisation 'updated'), {specialisation_comment}"
+
+      with subtest('The updated stable entry boots correctly'):
+        machine.reboot()
+        machine.wait_for_unit('multi-user.target')
+        machine.succeed("grep -x updated /etc/stable-current-marker")
+
+      with subtest('Duplicate matches do not invent a generation or timestamp'):
+        machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${updatedSystem}")
+        machine.succeed("${updatedSystem}/bin/switch-to-configuration boot")
+        assert "init=${updatedSystem}/init" in menu_entry("/NixOS")
+        assert menu_entry("/NixOS").splitlines()[0] == "comment: " + specialisation_comment.split(", built on ")[0]
+
+      with subtest('Rollback describes the installed generation, not the newest one'):
+        machine.succeed("nix-env -p /nix/var/nix/profiles/system --rollback")
+        machine.succeed("${originalSystem}/bin/switch-to-configuration boot")
+        assert "init=${originalSystem}/init" in menu_entry("/NixOS")
+        assert menu_entry("/NixOS").splitlines()[0] == f"comment: Generation {generation}, {generation_comment}"
+        assert "init=${updatedSystem}/init" in menu_entry("//Generation " + str(int(generation) + 1))
+        machine.reboot()
+        machine.wait_for_unit('multi-user.target')
+        machine.fail("test -e /etc/stable-current-marker")
+    '';
+}
