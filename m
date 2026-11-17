From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/limine: render static global config in Nix
Date: Tue, 17 Nov 2026 13:14:07 +0000
Message-ID: <589509.patch.6ed4656d4146@nixpkgs.nixlore.dev>
In-Reply-To: <589509@nixpkgs.nixlore.dev>
References: <589509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589509/commits/6ed4656d41469ef5bb0340dedf82117cc3b58262
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../boot/loader/limine/limine-install.py      | 82 +------------------
 .../system/boot/loader/limine/limine.nix      | 45 ++++++++--
 2 files changed, 42 insertions(+), 85 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index a61c35901879..65d6a1ca434f 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -58,10 +58,6 @@ def config(*path: str) -> Optional[Any]:
     return result
 
 
-def bool_to_yes_no(value: bool) -> str:
-    return "yes" if value else "no"
-
-
 def get_system_path(
     profile: str = "system", gen: Optional[str] = None, spec: Optional[str] = None
 ) -> str:
@@ -500,15 +496,6 @@ def is_pe_coff_image(path: str) -> bool:
         return False
 
 
-def option_from_config(name: str, config_path: List[str]) -> str:
-    value = config(*config_path)
-    if value is None:
-        return ""
-    if isinstance(value, bool):
-        value = bool_to_yes_no(value)
-    return f"{name}: {value}\n"
-
-
 def install_bootloader() -> None:
     global limine_install_dir
 
@@ -578,83 +565,18 @@ def install_bootloader() -> None:
     for profile in get_profiles():
         profiles += [(profile, get_gens(profile))]
 
-    timeout = config("timeout")
-    editor_enabled = bool_to_yes_no(config("enableEditor"))
-    hash_mismatch_panic = bool_to_yes_no(config("panicOnChecksumMismatch"))
-    graphics = bool_to_yes_no(config("style", "graphicalTerminal", "enable"))
-
     current_system = sys.argv[1]
     with open(os.path.join(current_system, "boot.json"), "r") as file:
         current_system_json = json.load(file)
     current_system_boot_spec = bootjson_to_bootspec(current_system_json)
 
-    config_file = str(config("extraConfig")) + "\n"
-    config_file += textwrap.dedent(f"""
-        timeout: {timeout}
-        editor_enabled: {editor_enabled}
-        hash_mismatch_panic: {hash_mismatch_panic}
-        graphics: {graphics}
-        default_entry: 1
-    """)
+    config_file = str(config("globalConfig"))
 
-    for wallpaper in config("style", "wallpapers"):
+    for wallpaper in config("wallpapers"):
         config_file += (
             f"""wallpaper: {get_copied_path_uri(wallpaper, "wallpapers")}\n"""
         )
 
-    config_file += option_from_config("wallpaper_style", ["style", "wallpaperStyle"])
-    config_file += option_from_config("backdrop", ["style", "backdrop"])
-
-    config_file += option_from_config(
-        "interface_resolution", ["style", "interface", "resolution"]
-    )
-    config_file += option_from_config(
-        "interface_branding", ["style", "interface", "branding"]
-    )
-    config_file += option_from_config(
-        "interface_branding_colour", ["style", "interface", "brandingColor"]
-    )
-    config_file += option_from_config(
-        "interface_help_colour", ["style", "interface", "helpColor"]
-    )
-    config_file += option_from_config(
-        "interface_help_colour_bright", ["style", "interface", "helpColorBright"]
-    )
-    config_file += option_from_config(
-        "interface_help_hidden", ["style", "interface", "helpHidden"]
-    )
-    if config("style", "graphicalTerminal", "enable"):
-        config_file += option_from_config(
-            "term_font_scale", ["style", "graphicalTerminal", "font", "scale"]
-        )
-        config_file += option_from_config(
-            "term_font_spacing", ["style", "graphicalTerminal", "font", "spacing"]
-        )
-        config_file += option_from_config(
-            "term_palette", ["style", "graphicalTerminal", "palette"]
-        )
-        config_file += option_from_config(
-            "term_palette_bright", ["style", "graphicalTerminal", "brightPalette"]
-        )
-        config_file += option_from_config(
-            "term_foreground", ["style", "graphicalTerminal", "foreground"]
-        )
-        config_file += option_from_config(
-            "term_background", ["style", "graphicalTerminal", "background"]
-        )
-        config_file += option_from_config(
-            "term_foreground_bright", ["style", "graphicalTerminal", "brightForeground"]
-        )
-        config_file += option_from_config(
-            "term_background_bright", ["style", "graphicalTerminal", "brightBackground"]
-        )
-        config_file += option_from_config(
-            "term_margin", ["style", "graphicalTerminal", "margin"]
-        )
-        config_file += option_from_config(
-            "term_margin_gradient", ["style", "graphicalTerminal", "marginGradient"]
-        )
-
     config_file += textwrap.dedent(f"""
         # {config("distroName")} boot entries start here
     """)
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 5fa320dd599a..7c2db76d6c3e 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -7,9 +7,49 @@
 let
   cfg = config.boot.loader.limine;
   efi = config.boot.loader.efi;
+  globalConfig =
+    let
+      boolToYesNo = value: if value then "yes" else "no";
+      option = name: value: lib.optionalString (value != null) "${name}: ${toString value}\n";
+      boolOption = name: value: "${name}: ${boolToYesNo value}\n";
+      inherit (cfg) style;
+      inherit (style) interface graphicalTerminal;
+    in
+    lib.concatStrings [
+      (lib.optionalString (cfg.extraConfig != "") "${lib.removeSuffix "\n" cfg.extraConfig}\n\n")
+      (option "timeout" (if config.boot.loader.timeout == null then "no" else config.boot.loader.timeout))
+      (boolOption "editor_enabled" cfg.enableEditor)
+      (boolOption "hash_mismatch_panic" cfg.panicOnChecksumMismatch)
+      (boolOption "graphics" graphicalTerminal.enable)
+      "default_entry: 1\n"
+      (option "wallpaper_style" style.wallpaperStyle)
+      (option "backdrop" style.backdrop)
+      (option "interface_resolution" interface.resolution)
+      (option "interface_branding" interface.branding)
+      (option "interface_branding_colour" interface.brandingColor)
+      (option "interface_help_colour" interface.helpColor)
+      (option "interface_help_colour_bright" interface.helpColorBright)
+      (boolOption "interface_help_hidden" interface.helpHidden)
+      (lib.optionalString graphicalTerminal.enable (
+        lib.concatStrings [
+          (option "term_font_scale" graphicalTerminal.font.scale)
+          (option "term_font_spacing" graphicalTerminal.font.spacing)
+          (option "term_palette" graphicalTerminal.palette)
+          (option "term_palette_bright" graphicalTerminal.brightPalette)
+          (option "term_foreground" graphicalTerminal.foreground)
+          (option "term_background" graphicalTerminal.background)
+          (option "term_foreground_bright" graphicalTerminal.brightForeground)
+          (option "term_background_bright" graphicalTerminal.brightBackground)
+          (option "term_margin" graphicalTerminal.margin)
+          (option "term_margin_gradient" graphicalTerminal.marginGradient)
+        ]
+      ))
+    ];
   limineInstallConfig = pkgs.writeText "limine-install.json" (
     builtins.toJSON {
       inherit (config.system.nixos) distroName;
+      inherit globalConfig;
+      inherit (cfg.style) wallpapers;
       nixPath = config.nix.package;
       efiBootMgrPath = if cfg.efiSupport then pkgs.efibootmgr else null;
       liminePath = cfg.package;
@@ -25,17 +65,12 @@ let
       partitionIndex = cfg.partitionIndex;
       force = cfg.force;
       enrollConfig = cfg.enrollConfig;
-      style = cfg.style;
       resolution = cfg.resolution;
       maxGenerations = if cfg.maxGenerations == null then 0 else cfg.maxGenerations;
       hostArchitecture = pkgs.stdenv.hostPlatform.parsed.cpu;
-      timeout = if config.boot.loader.timeout == null then "no" else config.boot.loader.timeout;
-      enableEditor = cfg.enableEditor;
-      extraConfig = cfg.extraConfig;
       extraEntries = cfg.extraEntries;
       additionalFiles = cfg.additionalFiles;
       validateChecksums = cfg.validateChecksums;
-      panicOnChecksumMismatch = cfg.panicOnChecksumMismatch;
     }
   );
   defaultWallpaper = pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader.gnomeFilePath;
