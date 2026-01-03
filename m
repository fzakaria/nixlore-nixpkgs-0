From: "AndreiCravtov" <AndreiCravtov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.astra-monitor: cannot detect libgtop
Date: Sat, 03 Jan 2026 20:24:14 +0000
Message-ID: <474449.c3707331880@nixpkgs.nixlore.dev>
In-Reply-To: <474449@nixpkgs.nixlore.dev>
References: <474449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474449#issuecomment-3707331880
X-GitHub-Login: AndreiCravtov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to set this in home manager:

```nix
systemd.user.sessionVariables = {
    GI_TYPELIB_PATH = pkgs.libgtop + "/lib/girepository-1.0/";
};
```

but I haven't tried what you've suggested, mostly because I've stumbled across [this NixOS guide](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package) that uses `replaceVars` and `.patch` files to replace `GI_TYPELIB_PATH` in GNOME Shell extensions; and this is already done [here in `nixpkgs`](https://github.com/NixOS/nixpkgs/blob/e981466fbb08e6231a1377539ff17fbba3270fda/pkgs/by-name/gn/gnome-shell-extensions/package.nix#L25-L32) to patch [GMenu for for `apps-menu` extension](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch) and [GTop for for `system-monitor`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gn/gnome-shell-extensions/fix_gtop.patch):

```nix
...
  patches = [
    (replaceVars ./fix_gmenu.patch {
      gmenu_path = "${gnome-menus}/lib/girepository-1.0";
    })
    (replaceVars ./fix_gtop.patch {
      gtop_path = "${libgtop}/lib/girepository-1.0";
    })
  ];
...
```

---

I've basically just copied the same thing for Astra monitor (but in the form of an overlay) and it works fine:

A patch file:
```diff
diff --git a/src/utils/utils.js b/src/utils/utils.js
index 05a02c3..c91bd81 100644
--- a/src/utils/utils.js
+++ b/src/utils/utils.js
@@ -19,11 +19,16 @@
  */
 import GLib from 'gi://GLib';
 import Gio from 'gi://Gio';
+import GIRepository from "gi://GIRepository?version=3.0";
 import Config from '../config.js';
 import Signal from '../signal.js';
 import CommandSubprocess from './commandSubprocess.js';
 import CommandHelper from './commandHelper.js';
 import XMLParser from './xmlParser.js';
+
+const _v3repo = GIRepository.Repository.dup_default();
+_v3repo.prepend_search_path('@gtop_path@');
+
 class Utils {
     static init({ service, extension, metadata, settings, ProcessorMonitor, GpuMonitor, MemoryMonitor, StorageMonitor, NetworkMonitor, SensorsMonitor, }) {
         if (extension)
```

The overlay:
```nix
self: super: {
  gnomeExtensions =
    super.gnomeExtensions
    // {
      astra-monitor = super.gnomeExtensions.astra-monitor.overrideAttrs (old: {
        patches =
          (old.patches or [])
          ++ [
            (super.replaceVars ./fix_astra-monitor_gtop.patch {
              gtop_path = "${super.libgtop}/lib/girepository-1.0";
            })
          ];
      });
    };
}
```

---

But you've said that this isn't the correct/recommended approach for Astra, which (with the context of the official Astra docs) makes sense. But I'm curious, why is that approach (of patching) taken for the other two extensions mentioned? Or is [this NixOS guide](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package) just outdated?

# Edit

There seems to be [a whole file](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/desktops/gnome/extensions/extensionOverrides.nix) dedicated to patching the paths of various GNOME extensions in `nixpkgs`?? Or I might be off, I'm not too familiar with the structure of `nixpkgs`.
