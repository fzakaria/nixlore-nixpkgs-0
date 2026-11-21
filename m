From: "Albert Bogusz" <albert@bogusz.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: Add expandGenerations option
Date: Sat, 21 Nov 2026 19:50:47 +0000
Message-ID: <591438.patch.298cd1785651@nixpkgs.nixlore.dev>
In-Reply-To: <591438@nixpkgs.nixlore.dev>
References: <591438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591438/commits/298cd17856519d951a39d917e461372504efa487
X-GitHub-Login: albertbogusz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Controls whether the top-level generation directories/groups in the boot menu (for example "NixOS
generations" or "NixOS profile 'foo'") are expanded by default. Defaults to `true`, matching current
behaviour.

As per Limine's config docs:
https://github.com/Limine-Bootloader/Limine/blob/d099fed6e37be1a66871ab60f145838f762f3e6b/CONFIG.md#menu-entries-and-sub-entries,
a directory entry is expanded by default if its name is prefixed with `+`. When the option is
`false`, the `+` is omitted.
---
 .../system/boot/loader/limine/limine-install.py      |  2 +-
 nixos/modules/system/boot/loader/limine/limine.nix   | 12 ++++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index a61c35901879..e765db616e5b 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -666,7 +666,7 @@ def install_bootloader() -> None:
         group_name = (
             "generations" if profile == "system" else f"profile '{profile}'"
         )
-        config_file += f"/+{config('distroName')} {group_name}\n"
+        config_file += f"/{'+' if config('expandGenerations') else ''}{config('distroName')} {group_name}\n"
 
         isFirst = True
 
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 5fa320dd599a..5a2ae14edadf 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -28,6 +28,7 @@ let
       style = cfg.style;
       resolution = cfg.resolution;
       maxGenerations = if cfg.maxGenerations == null then 0 else cfg.maxGenerations;
+      expandGenerations = cfg.expandGenerations;
       hostArchitecture = pkgs.stdenv.hostPlatform.parsed.cpu;
       timeout = if config.boot.loader.timeout == null then "no" else config.boot.loader.timeout;
       enableEditor = cfg.enableEditor;
@@ -76,6 +77,17 @@ in
       '';
     };
 
+    expandGenerations = lib.mkOption {
+      default = true;
+      example = false;
+      type = lib.types.bool;
+      description = ''
+        Whether the top-level generation groups in the boot menu (for example
+        "NixOS generations" or "NixOS profile 'foo'") are expanded by default.
+        When set to false, they start collapsed and can be opened from the menu.
+      '';
+    };
+
     extraConfig = lib.mkOption {
       default = "";
       type = lib.types.lines;
