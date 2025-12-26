From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing panel icons
Date: Fri, 26 Dec 2025 19:27:11 +0000
Message-ID: <470057.c3693271199@nixpkgs.nixlore.dev>
In-Reply-To: <470057@nixpkgs.nixlore.dev>
References: <470057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470057#issuecomment-3693271199
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro too. Oddly enough `telegram-desktop` has no such issue. I'm on a653104 and its system tray item is showing just fine. I also noticed the following error:

```
~ via  impure (shell) 
❯ polychromatic-tray-applet 
/nix/store/71yw0gpwqb6ny2gi4xryc0mjsji0z8b1-polychromatic-0.9.3/bin/.polychromatic-tray-applet-wrapped:163: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)
```

Is this possibly related to GNOME trying to phase out the system tray? This might be a GNOME/GTK issue, not a COSMIC one.

EDIT: Maybe not:

```
❯ nix build github:NixOS/nixpkgs/418468ac9527e799809c900eda37cbff999199b6#polychromatic

~ took 18s 
❯ result/bin/polychromatic-tray-applet 
/nix/store/gfp0pzpcpp2p7plna3prncm443lv72nz-polychromatic-0.9.3/bin/.polychromatic-tray-applet-wrapped:163: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)
```

and the image still doesn't show.

EDIT 2: It seems polychromatic uses both GTK and Qt? I'll try `gcfeederd` and see if that gives any other useful data. `telegram-desktop` uses Qt.

EDIT 3: Can repro with gcfeederd too:

```
~ took 29s 
❯ nix build github:Sirius902/nixos-config#gcfeederd --override-input nixpkgs nixpkgs 
warning: not writing modified lock file of flake 'github:Sirius902/nixos-config':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/3e2499d5539c16d0d173ba53552a4ff8547f4539?narHash=sha256-QEhk0eXgyIqTpJ/ehZKg9IKS7EtlWxF3N7DXy42zPfU%3D' (2025-12-25)
  → 'path:/nix/store/bqqk8vbs25c99wvxiib1jdmba3ppm7lv-1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source?lastModified=1&narHash=sha256-3xY8CZ4rSnQ0NqGhMKAy5vgC%2B2IVK0NoVEzDoOh4DA4%3D' (1970-01-01)
warning: download buffer is full; consider increasing the 'download-buffer-size' setting

~ took 4m6s 
❯ result/bin/gcfeederd 
2025-12-26T19:37:22.831581Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:22.921431Z  WARN gcfeederd::services::config: Failed to read config file, using default config: No such file or directory (os error 2)
2025-12-26T19:37:22.921499Z  INFO gcfeederd::services::driver: Using profile "default" for port Three
2025-12-26T19:37:22.921508Z  INFO gcfeederd::services::driver: Using profile "default" for port Two
2025-12-26T19:37:22.921523Z  INFO gcfeederd::services::driver: evdev driver created
2025-12-26T19:37:22.921524Z  INFO gcfeederd::services::driver: evdev driver created
2025-12-26T19:37:22.921524Z  INFO gcfeederd::services::driver: Using profile "default" for port Four
2025-12-26T19:37:22.921539Z  INFO gcfeederd::services::driver: Using profile "default" for port One
2025-12-26T19:37:22.921571Z  INFO gcfeederd::services::driver: evdev driver created
2025-12-26T19:37:22.921584Z  INFO gcfeederd::services::driver: evdev driver created
Gtk-Message: 14:37:22.951: Failed to load module "colorreload-gtk-module"
2025-12-26T19:37:23.831126Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:24.831468Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:25.830591Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:26.831155Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:27.831731Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:28.831445Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:29.831452Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:30.830837Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:31.831418Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
2025-12-26T19:37:32.831019Z DEBUG gcfeederd::services::adapter: Adapter is still disconnected, trying again in 1s
^C2025-12-26T19:37:33.222609Z  INFO gcfeederd: Stopping input server service...
2025-12-26T19:37:33.222640Z DEBUG gcfeederd::services::input_server: Shutting down input server tasks...
2025-12-26T19:37:33.222671Z DEBUG gcfeederd::services::input_server: Input server tasks finished!
2025-12-26T19:37:33.222679Z  INFO gcfeederd::services::input_server: Input server service finished
2025-12-26T19:37:33.222692Z  INFO gcfeederd: Input server service stopped!
2025-12-26T19:37:33.222698Z  INFO gcfeederd: Stopping driver service...
2025-12-26T19:37:33.222705Z DEBUG gcfeederd::services::driver: Shutting down driver tasks...
2025-12-26T19:37:33.222771Z DEBUG gcfeederd::services::driver: Driver tasks finished!
2025-12-26T19:37:33.222794Z  INFO gcfeederd::services::driver: Driver service finished
2025-12-26T19:37:33.222804Z  INFO gcfeederd: Driver service stopped!
2025-12-26T19:37:33.222812Z  INFO gcfeederd: Stopping adapter service...
2025-12-26T19:37:33.222826Z DEBUG gcfeederd::services::adapter: Shutting down adapter tasks...
2025-12-26T19:37:33.222876Z DEBUG gcfeederd::services::adapter: Adapter tasks finished!
2025-12-26T19:37:33.222905Z  INFO gcfeederd::services::adapter: Adapter service finished
2025-12-26T19:37:33.222944Z  INFO gcfeederd: Adapter service stopped!
2025-12-26T19:37:33.222962Z  INFO gcfeederd: Stopping config service...
2025-12-26T19:37:33.222985Z  INFO gcfeederd::services::config: Config service finished
2025-12-26T19:37:33.223012Z  INFO gcfeederd: Config service stopped!
2025-12-26T19:37:33.223049Z  INFO gcfeederd: Waiting for task tracker...
2025-12-26T19:37:33.223060Z  INFO gcfeederd: Task tracker finished!
2025-12-26T19:37:33.223068Z  INFO gcfeederd: Stopping tray service...
2025-12-26T19:37:33.223124Z  INFO gcfeederd: Tray service stopped!
```

`polychromatic` and `gcfeeder` seem to both be GTK 3. They also both use appindicator.

EDIT 4:

It seems that for [SNI](https://specifications.freedesktop.org/status-notifier-item/latest/status-notifier-item.html#status-notifier-item-properties-iconname), COSMIC will prefer an `IconName` to a `IconPixmap`, even if the icon does not exist. If the icon doesn't exist, it will always display a blank entry, even if `IconPixmap` is valid. According to the spec, this is actually correct behavior but there is a todo of maybe suggesting using the pixmap as a fallback.

EDIT 5:

`gcfeeder` seems to use https://github.com/Ciantic/trayicon-rs, which has no linux implementation. I'm surprised it works at all! I'd suggest moving to https://github.com/tauri-apps/tray-icon, which has proper linux support.

EDIT 6: ~~It seems COSMIC doesn't have full appindicator support:~~

```
❯ polychromatic-tray-applet --force-appindicator
AppIndicator3 not available, falling back to AyatanaAppIndicator3...
/nix/store/71yw0gpwqb6ny2gi4xryc0mjsji0z8b1-polychromatic-0.9.3/bin/.polychromatic-tray-applet-wrapped:163: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)
^C
(polychromatic-tray-applet:40978): Gtk-CRITICAL **: 15:26:27.259: gtk_main_quit: assertion 'main_loops != NULL' failed
```

EDIT 7: Actually this is a packaging issue with polychromatic. It's missing `libappindicator`, which is required for `gobject-introspection` to support appindicator. Therefore, the import that's used to check support fails.

EDIT 8: Raw appindicator still fails to display an image though. Here's what I used.

```
~ via  took 44s 
❯ nix repl nixpkgs
Nix 2.32.4
Type :? for help.
Loading installable 'flake:nixpkgs#'...
Added 7 variables.
checks, devShells, formatter, htmlDocs, legacyPackages, lib, nixosModules
nix-repl> legacyPackages.x86_64-linux.polychromatic.overrideAttrs (old: { propagatedBuildInputs = old.propagatedBuildInputs ++ [ legacyPackage«derivation /nix/store/n1arr2k7hfxx1mjsyyz68njmxi5b9pzf-polychromatic-0.9.3.drv»



~ via  took 25s 
❯ nix build /nix/store/n1arr2k7hfxx1mjsyyz68njmxi5b9pzf-polychromatic-0.9.3.drv^*

~ via  took 7s 
❯ result/bin/polychromatic-tray-applet --force-appindicator
/nix/store/bazq6ag33ixg09rbjbiav4ihqafg7w67-polychromatic-0.9.3/bin/.polychromatic-tray-applet-wrapped:163: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)
```

EDIT 9: It seems this is a bug in polychromatic; they're using the wrong `Indicator` constructor. They're passing the path to the icon in place of the actual icon name.

Ref: https://lazka.github.io/pgi-docs/AyatanaAppIndicator3-0.1/classes/Indicator.html#AyatanaAppIndicator3.Indicator

Ref: https://github.com/polychromatic/polychromatic/blob/8f6c7276653ca99aeb5165caeaa6c786adda4071/polychromatic-tray-applet#L123
