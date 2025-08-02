From: "ayasa520" <ayasa520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: various fixes
Date: Sat, 02 Aug 2025 12:28:49 +0000
Message-ID: <429140.c3146474393@nixpkgs.nixlore.dev>
In-Reply-To: <429140@nixpkgs.nixlore.dev>
References: <429140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429140#issuecomment-3146474393
X-GitHub-Login: ayasa520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am the developer of waydroid-helper. I'm a NixOS beginner, and after some attempts, I managed to get the shared folder working properly.

Here is my package.nix: https://paste.ubuntu.com/p/DfXWHQpsgM/

I added the following configuration to /etc/nixos/configuration.nix:
```nix
let
    waydroid-helper-local = pkgs.callPackage /home/rikka/waydroid-helper/package.nix {};
in {
    systemd.packages = [ waydroid-helper-local ];
    services.dbus.packages = [ waydroid-helper-local ];
}
```
After that, rebuild the system:
```
sudo nixos-rebuild switch
```
Start the required services:
```
systemctl --user start waydroid-monitor.service
sudo systemctl start waydroid-mount.service
```
Configure the shared directory in waydroid-helper.

To monitor the process, use` journalctl --user-unit waydroid-monitor.service -f` to view the logs. If everything works correctly, you should see output similar to this:
```
Aug 02 19:58:50 nixos systemd[2023]: Started Waydroid Session DBus Monitor.
Aug 02 19:58:51 nixos waydroid-helper[8803]: INFO - Start monitoring file: /var/lib/waydroid/waydroid.log
Aug 02 20:09:42 nixos waydroid-helper[8803]: INFO - mount /home/rikka/Music to /home/rikka/.local/share/waydroid/data/media/0/Music succeeded
```
https://github.com/user-attachments/assets/6352ce2e-80ff-4ee9-8851-2135b9fec280

Note: I am running NixOS 25.05 x86_64 in a virtual machine, so the results may differ on physical hardware.
