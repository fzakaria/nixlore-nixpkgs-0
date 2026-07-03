From: "idoc1923" <idoc1923@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Fri, 03 Jul 2026 18:55:27 +0000
Message-ID: <538078.c4878769432@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-4878769432
X-GitHub-Login: idoc1923
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I changed my config and forgot what the correct manual tmpfiles rules were, so I can't give you the logs related to that. But I can give you the logs for when "automatic" tmpfile creation by the `nextcloud` module itself doesn't work like it should:

> You mention that specifying it a second time in your config solved your problem. Can you check for me if the entries about `/srv/nextcloud` are twice in `/etc/tmpfiles.d/00-nixos.conf` on your system, please? (That should be the case, just to rule out the obvious thing).

All folders/mounts deleted and unmounted, this is as close to stock as can get.
**tmpfile rules not manually specified:**
Log

[root@jean:/etc/nixis]# sudo journalctl --rotate; journalctl --vacuum-time=1s; nix-collect-garbage -d; nix-collect-garbage; umount /var/lib/nextcloud /var/lib/postgresql /srv/nextcloud; rm -rf /var/lib/nextcloud /var/lib/redis-nextcloud /var/lib/postgresql /srv/nextcloud; rm -rf /etc/tmpfiles.d/00-nixos.conf; umount /srv # for deleting every single relevant folder and file. this is how I ensure no old state would be affecting this.

[root@jean:/etc/nixos]# nixos-rebuild switch
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
Checking switch inhibitors... done
Installing Lanzaboote to "/boot"...
Collecting garbage...
Successfully installed Lanzaboote.
activating the configuration...
[agenix] creating new generation in /run/agenix.d/35
[agenix] decrypting secrets...
decrypting '/nix/store/b2pmh9dzlf7hwfg093l1f5ihpvjmprl7-maintenance_passwd.age' to '/run/agenix.d/35/maintenance_passwd'...
decrypting '/nix/store/v6m3ablxmxwy2pmclcw8mjzlzy0hndmx-maintenance_passwd_hash.age' to '/run/agenix.d/35/maintenance_passwd_hash'...
decrypting '/nix/store/pjx6826yabwjrszikis4hz43kmqkmr9q-nextcloud_db_passwd.age' to '/run/agenix.d/35/nextcloud_db_passwd'...
[agenix] symlinking new secrets to /run/agenix (generation 35)...
[agenix] removing old secrets (generation 34)...
[agenix] chowning...
setting up /etc...
reloading user units for maintenance...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service, nextcloud-update-db.service
warning: the following units failed: nextcloud-setup.service
× nextcloud-setup.service
     Loaded: loaded (/etc/systemd/system/nextcloud-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2026-07-03 23:20:38 IST; 356ms ago
 Invocation: 60601ee5e9e047d4a9fb325c443299d9
    Process: 52414 ExecStart=/nix/store/hxfam5p3r4ggnd31psv7vqcgc0a1vgxj-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 52414 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2M
        CPU: 12ms

Jul 03 23:20:38 jean systemd[1]: Starting nextcloud-setup.service...
Jul 03 23:20:38 jean nextcloud-setup-start[52414]: /srv/nextcloud/config is not owned by user 'nextcloud'!
Jul 03 23:20:38 jean nextcloud-setup-start[52414]: Please check the logs via 'journalctl -u systemd-tmpfiles-setup'
Jul 03 23:20:38 jean nextcloud-setup-start[52414]: and make sure there are no unsafe path transitions.
Jul 03 23:20:38 jean nextcloud-setup-start[52414]: (https://nixos.org/manual/nixos/stable/#module-services-nextcloud-pitfalls-during-upgrade)
Jul 03 23:20:38 jean systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Jul 03 23:20:38 jean systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Jul 03 23:20:38 jean systemd[1]: Failed to start nextcloud-setup.service.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/ngw0iqibwi84qvdljpcxwyyd0592rimk-nixos-system-jean-26.11.20260629.b5aa0fb/bin/switch-to-configuration switch' returned non-zero exit status 4.

[root@jean:/etc/nixos]# systemd-tmpfiles --cat-config 2>/dev/null | grep nextcloud
d /srv/nextcloud 0750 nextcloud nextcloud - -
d /srv/nextcloud/config 0750 nextcloud nextcloud - -
d /srv/nextcloud/data 0750 nextcloud nextcloud - -
d /srv/nextcloud/store-apps 0750 nextcloud nextcloud - -
L+ /srv/nextcloud/config/override.config.php - - - - /nix/store/213grz8gs5gcca0n7g55lw1q4nrvcwg1-nextcloud-config.php

[root@jean:/etc/nixos]# journalctl -u systemd-tmpfiles-setup --since 'Jul 03 23:20:00'
-- No entries --

[root@jean:/etc/nixos]# journalctl -u systemd-tmpfiles-resetup --since 'Jul 03 23:20:00'
-- No entries --

> The logs indicate that nextcloud-setup failed at `Jul 03 15:46:53`. Can you check with `journalctl -u systemd-tmpfiles-resetup --since 'Jul 03 15:46:00'` whether that unit was started at that time? That's the one supposed to be urn on system activation that should create `/srv/nextcloud`.

From the lack of log entries above which I demonstrated (the times are correct), it seems to not have run at all, and the folders were never created.
```
[root@jean:/etc/nixos]# ls -la /srv/nextcloud
ls: cannot access '/srv/nextcloud': No such file or directory
```
> Finally, you mentioned that /srv/nextcloud is a mount. Can you share the configuration for that, please? Is the mountpoint /srv/ or /srv/nextcloud? Can you confirm that it was mounted before your first nixos-rebuild switch?

Mountpoint is `/srv`. No bindmounts or symlinks setup.
```
[root@jean:/]# mount
datapool/data on /srv type zfs (rw,noatime,xattr,posixacl,casesensitive)
```
Excerpt from my disk's `disko` config
```nix
        datasets = {
          data = {
            type = "zfs_fs";  
            options = {
              canmount = "on";
              mountpoint = "legacy"; # Set so ZFS module doesn't manage mounting
              # encrypt this dataset
              encryption = "aes-256-gcm";
              keyformat = "raw";
              keylocation = "file:///persist/zfs.key";
            };
            # This mount is determined by NixOS, not ZFS, hence systemd may be able to access it for mount ordering.
            mountpoint = "/srv";
          };
        };
```
My `nextcloud` config
```nix
{ config, pkgs, ... }:

{
  services.nextcloud = {
    autoUpdateApps = {
      enable = true;
      startAt = "05:00:00";
    };
    config = {
      adminpassFile = config.age.secrets.admin_passwd.path;
      adminuser = "admin";
      dbtype = "pgsql";
    };
    configureRedis = true;
    database.createLocally = true;
    enable = true;
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps)
        bookmarks
        calendar
        contacts
        cookbook
        deck
        groupfolders
        maps
        notes
        previewgenerator
        tasks
        ;
    };
    extraAppsEnable = true;
    home = "/srv/nextcloud";
    hostName = "jean.home.arpa";
    #https = true;
    imaginary.enable = true;
    maxUploadSize = "4G";
    notify_push.enable = true;
    package = pkgs.nextcloud33;
    phpOptions = {
      "opcache.interned_strings_buffer" = "32";
      "opcache.memory_consumption" = "256";
    };
    settings = {
      enabledPreviewProviders = [
        "OC\\Preview\\BMP"
        "OC\\Preview\\GIF"
        "OC\\Preview\\JPEG"
        "OC\\Preview\\Krita"
        "OC\\Preview\\MarkDown"
        "OC\\Preview\\MP3"
        "OC\\Preview\\OpenDocument"
        "OC\\Preview\\PNG"
        "OC\\Preview\\TXT"
        "OC\\Preview\\XBitmap"
        # Not included by default
        "OC\\Preview\\HEIC"
        "OC\\Preview\\Movie"
        "OC\\Preview\\MP4"
      ];
      skeletondirectory = "${config.services.nextcloud.package}/core/skeleton";
    };

  };

  # Need ffmpeg to handle video thumbnails
  environment.systemPackages = with pkgs; [
    ffmpeg
  ];

  networking.firewall.allowedTCPPorts = [ 80 443 ];

  services.redis.servers.nextcloud = {
    save = [ ];
    appendOnly = false;
  };
}
```
I think, `systemd-tmpfiles-resetup` **didn't even restart** even if I delete every directory, and re-run `nixos-rebuild switch`. the `systemd-tmpfiles-resetup` unit will just not create the directories, and `nextcloud-setup` will complain and crash. Then that means this error is out of scope for `nextcloud` module (but nonetheless still needs to be solved so people can use `nextcloud` like they expect?)
I think, from the timings in this log, it practically proves it: Notice `ExecMainExitTimestamp`, and how it *didn't change* after running `nixos-rebuild switch`. It means `nixos-rebuild switch` isn't restarting `systemd-tmpfiles-resetup` like I expect it to
```
[root@jean:/etc/nixos]# systemctl show systemd-tmpfiles-resetup.service   -p ExecMainStartTimestamp   -p ExecMainExitTimestampExecMainStartTimestamp=Fri 2026-07-03 23:43:32 IST
ExecMainExitTimestamp=Fri 2026-07-03 23:43:32 IST

[root@jean:/etc/nixos]# nixos-rebuild switch 
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
Checking switch inhibitors... done
Installing Lanzaboote to "/boot"...
Collecting garbage...
Successfully installed Lanzaboote.
activating the configuration...
[agenix] creating new generation in /run/agenix.d/40
[agenix] decrypting secrets...
decrypting '/nix/store/b2pmh9dzlf7hwfg093l1f5ihpvjmprl7-maintenance_passwd.age' to '/run/agenix.d/40/maintenance_passwd'...
decrypting '/nix/store/v6m3ablxmxwy2pmclcw8mjzlzy0hndmx-maintenance_passwd_hash.age' to '/run/agenix.d/40/maintenance_passwd_hash'...
decrypting '/nix/store/pjx6826yabwjrszikis4hz43kmqkmr9q-nextcloud_db_passwd.age' to '/run/agenix.d/40/nextcloud_db_passwd'...
[agenix] symlinking new secrets to /run/agenix (generation 40)...
[agenix] removing old secrets (generation 39)...
[agenix] chowning...
setting up /etc...
reloading user units for maintenance...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service, nextcloud-update-db.service, srv.mount
warning: the following units failed: nextcloud-setup.service
× nextcloud-setup.service
     Loaded: loaded (/etc/systemd/system/nextcloud-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Sat 2026-07-04 00:03:26 IST; 342ms ago
 Invocation: 98ec2e49e9464c4eb28f80dd4f4d9047
    Process: 63624 ExecStart=/nix/store/hxfam5p3r4ggnd31psv7vqcgc0a1vgxj-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 63624 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.2M
        CPU: 11ms

Jul 04 00:03:26 jean systemd[1]: Starting nextcloud-setup.service...
Jul 04 00:03:26 jean nextcloud-setup-start[63624]: /srv/nextcloud/config is not owned by user 'nextcloud'!
Jul 04 00:03:26 jean nextcloud-setup-start[63624]: Please check the logs via 'journalctl -u systemd-tmpfiles-setup'
Jul 04 00:03:26 jean nextcloud-setup-start[63624]: and make sure there are no unsafe path transitions.
Jul 04 00:03:26 jean nextcloud-setup-start[63624]: (https://nixos.org/manual/nixos/stable/#module-services-nextcloud-pitfalls-during-upgrade)
Jul 04 00:03:26 jean systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Jul 04 00:03:26 jean systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Jul 04 00:03:26 jean systemd[1]: Failed to start nextcloud-setup.service.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/ngw0iqibwi84qvdljpcxwyyd0592rimk-nixos-system-jean-26.11.20260629.b5aa0fb/bin/switch-to-configuration switch' returned non-zero exit status 4.

[root@jean:/etc/nixos]# systemctl show systemd-tmpfiles-resetup.service   -p ExecMainStartTimestamp   -p ExecMainExitTimestamp
ExecMainStartTimestamp=Fri 2026-07-03 23:43:32 IST
ExecMainExitTimestamp=Fri 2026-07-03 23:43:32 IST

[root@jean:/etc/nixos]# systemctl restart systemd-tmpfiles-resetup.service

[root@jean:/etc/nixos]# systemctl show systemd-tmpfiles-resetup.service \
  -p ExecMainStartTimestamp
ExecMainStartTimestamp=Sat 2026-07-04 00:04:14 IST
```
Attempting to ensure a correct systemd unit ordering, using this snippet, had no effectt
```
  systemd.services.nextcloud-setup = {
    after = [ "systemd-tmpfiles-resetup.service" ];
    requires = [ "systemd-tmpfiles-resetup.service" ];
  };
```
