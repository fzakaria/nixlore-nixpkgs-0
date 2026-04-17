From: "micha4w" <micha4w@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/systemd-boot: Add current generation entry
Date: Fri, 17 Apr 2026 19:04:00 +0000
Message-ID: <510984.patch.2425f96e2927@nixpkgs.nixlore.dev>
In-Reply-To: <510984@nixpkgs.nixlore.dev>
References: <510984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510984/commits/2425f96e292745c1455861e452a0a50d406da7d5
X-GitHub-Login: micha4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be able to automatically boot into the newest version when using
rememberLastChoice, we use a custom entry which always points to the
current generation. That way if you add a generation the current
generation entry will now point to the new generation, systemd-
boot will still use our current generation entry and thus boot into
the newest version.
---
 .../systemd-boot/systemd-boot-builder.py      | 40 ++++++++++++++++---
 nixos/tests/systemd-boot.nix                  | 23 ++++++++++-
 2 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 20b8f894a0e2..9e49740f9896 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -87,12 +87,14 @@ def system_dir(profile: str | None, generation: int, specialisation: str | None)
 
 BOOT_ENTRY = """title {title}
 sort-key {sort_key}
-version Generation {generation} {description}
+version {version_prefix} {generation} {description}
 linux {kernel}
 initrd {initrd}
 options {kernel_params}
 """
 
+CURRENT_GENERATION_ID = "nixos-current-generation.conf"
+
 def generation_conf_filename(profile: str | None, generation: int, specialisation: str | None) -> str:
     pieces = [
         "nixos",
@@ -104,14 +106,14 @@ def generation_conf_filename(profile: str | None, generation: int, specialisatio
     return "-".join(p for p in pieces if p) + ".conf"
 
 
-def write_loader_conf(profile: str | None, generation: int, specialisation: str | None) -> None:
+def write_loader_conf() -> None:
     tmp = LOADER_CONF.with_suffix(".tmp")
     with tmp.open('x') as f:
         f.write(f"timeout {TIMEOUT}\n")
         if REMEMBER_LAST_CHOICE:
             default_setting = "@saved"
         else:
-            default_setting = generation_conf_filename(profile, generation, specialisation)
+            default_setting = CURRENT_GENERATION_ID
         f.write("default %s\n" % default_setting)
 
         if not EDITOR:
@@ -220,6 +222,7 @@ def write_entry(profile: str | None, generation: int, specialisation: str | None
     with tmp_path.open("w") as f:
         f.write(BOOT_ENTRY.format(title=title,
                     sort_key=bootspec.sortKey,
+                    version_prefix="Generation",
                     generation=generation,
                     kernel=f"/{kernel}",
                     initrd=f"/{initrd}",
@@ -233,6 +236,29 @@ def write_entry(profile: str | None, generation: int, specialisation: str | None
         os.fsync(f.fileno())
     tmp_path.rename(entry_file)
 
+    if current:
+        current_entry_file = BOOT_MOUNT_POINT / "loader/entries" / CURRENT_GENERATION_ID
+
+        with tmp_path.open("w") as f:
+            f.write(BOOT_ENTRY.format(title=title + " - Current Profile",
+                        sort_key=bootspec.sortKey,
+                        # For ordering in list and so that shortcuts pick this generation
+                        version_prefix="z Current Generation",
+                        generation=generation,
+                        kernel=f"/{kernel}",
+                        initrd=f"/{initrd}",
+                        kernel_params=kernel_params,
+                        description=f"{bootspec.label}, built on {build_date}"))
+            if machine_id is not None:
+                f.write("machine-id %s\n" % machine_id)
+            if devicetree is not None:
+                f.write("devicetree %s\n" % devicetree)
+            f.flush()
+            os.fsync(f.fileno())
+
+        tmp_path.rename(current_entry_file)
+
+
 
 def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
     gen_list = run(
@@ -387,16 +413,18 @@ def install_bootloader(args: argparse.Namespace) -> None:
         gens += get_generations(profile)
 
     remove_old_entries(gens)
+    write_loader_conf()
 
     for gen in gens:
         try:
             bootspec = get_bootspec(gen.profile, gen.generation)
             is_default = Path(bootspec.init).parent == Path(args.default_config)
-            write_entry(*gen, machine_id, bootspec, current=is_default)
             for specialisation in bootspec.specialisations.keys():
                 write_entry(gen.profile, gen.generation, specialisation, machine_id, bootspec, current=is_default)
-            if is_default:
-                write_loader_conf(*gen)
+
+            # Run this last so that the current generation file will be this
+            write_entry(*gen, machine_id, bootspec, current=is_default)
+
         except OSError as e:
             # See https://github.com/NixOS/nixpkgs/issues/114552
             if e.errno == errno.EINVAL:
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index efd330361aa1..f22d9ea2aa82 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -655,11 +655,32 @@ in
     }
   );
 
+  currentGenerationFile = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-current-generation";
+      meta.maintainers = with lib.maintainers; [ micha4w ];
+
+      nodes.machine = common;
+
+      testScript =
+        { nodes, ... }:
+        ''
+          machine.start()
+          machine.wait_for_unit("multi-user.target")
+
+          machine.succeed(
+              "bootctl list | grep 'title: NixOS' | head -n1 | grep -q 'Current Profile'"
+          )
+        '';
+    }
+  );
+
   rememberLastChoice = runTest (
     { lib, ... }:
     {
       name = "systemd-boot-remember-last-choice";
-      meta.maintainers = with lib.maintainers; [ noar-t ];
+      meta.maintainers = with lib.maintainers; [ micha4w ];
 
       nodes.machine = {
         imports = [ common ];
