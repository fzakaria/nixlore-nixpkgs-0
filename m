From: "Jeremy O'Brien" <neutral@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: set default boot entry even when target is outside configurationLimit
Date: Thu, 28 May 2026 02:30:16 +0000
Message-ID: <525093.patch.bc36f2e2ca0f@nixpkgs.nixlore.dev>
In-Reply-To: <525093@nixpkgs.nixlore.dev>
References: <525093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525093/commits/bc36f2e2ca0ff7d1b1068ba908b232324630c9da
X-GitHub-Login: neutralinsomniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-boot-builder` only wrote loader.conf's `default` when the toplevel
passed by switch-to-configuration matched one of the last `configurationLimit`
generations. Selecting an older generation with `nix-env --switch-generation`
to a generation past the limit followed by `switch-to-configuration boot`
therefore silently left the default unchanged.

configurationLimit is meant to cap how many old generations appear in the menu,
not to prevent the requested configuration from becoming the default. Re-add the
requested generation to the list if it was truncated out, matching the behavior
GRUB's builder already has.
---
 .../systemd-boot/systemd-boot-builder.py      | 31 +++++++++++++++++--
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 3e917a7cf48f..58a8116bf53a 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -431,7 +431,9 @@ def boot_file(
     return (list(filter(None, [kernel, initrd, devicetree, entry])), bootctl_id)
 
 
-def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
+def get_generations(
+    profile: str | None = None, limit: int = CONFIGURATION_LIMIT
+) -> list[SystemIdentifier]:
     gen_list = run(
         [
             f"{NIX}/bin/nix-env",
@@ -445,14 +447,13 @@ def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
     gen_lines = gen_list.split("\n")
     gen_lines.pop()
 
-    configurationLimit = CONFIGURATION_LIMIT
     configurations = [
         SystemIdentifier(
             profile=profile, generation=int(line.split()[0]), specialisation=None
         )
         for line in gen_lines
     ]
-    return configurations[-configurationLimit:]
+    return configurations[-limit:]
 
 
 def cleanup_esp() -> None:
@@ -473,6 +474,18 @@ def get_profiles() -> list[str]:
         return []
 
 
+def generation_toplevel(gen: SystemIdentifier) -> Path:
+    return system_dir(*gen).resolve()
+
+
+def get_default_generation(default_config: Path) -> SystemIdentifier | None:
+    for profile in [None, *get_profiles()]:
+        for gen in reversed(get_generations(profile, limit=0)):
+            if generation_toplevel(gen) == default_config:
+                return gen
+    return None
+
+
 def install_bootloader(args: argparse.Namespace) -> None:
     try:
         with open("/etc/machine-id") as machine_file:
@@ -559,6 +572,18 @@ def install_bootloader(args: argparse.Namespace) -> None:
     default_config = Path(args.default_config)
     default_entry_id: str | None = None
 
+    # The toplevel that switch-to-configuration handed us to make the default may
+    # have been truncated out of the lists above by `configurationLimit`. `configurationLimit`
+    # is only meant to cap how many old generations appear in the menu, not to stop
+    # the requested configuration from getting an entry and becoming the default.
+    # Re-add it; otherwise the `if is_default` branch below never runs and the
+    # default boot entry is silently left unchanged.
+    resolved_default_config = default_config.resolve()
+    if not any(generation_toplevel(gen) == resolved_default_config for gen in gens):
+        default_gen = get_default_generation(resolved_default_config)
+        if default_gen is not None:
+            gens.append(default_gen)
+
     for gen in gens:
         bootspec = get_bootspec(gen.profile, gen.generation)
         if bootspec is None:
