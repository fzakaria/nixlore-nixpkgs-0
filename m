From: "idoc1923" <idoc1923@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Fri, 03 Jul 2026 10:39:50 +0000
Message-ID: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078
X-GitHub-Login: idoc1923
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When I run `nixos-rebuild switch` on a clean system, it errors out and crashes[1].
It doesn't create the required directory at `home`, and doesn't create its' subdirectories (`config`, `data`, `store-apps`) either[2].

This is despite the fact that the module seems to have registered the correct systemd-tmpfiles rules[3].
In that case, running
```
systemd-tmpfiles --create
nixos-rebuild switch
```
in that order seems to correctly create the files according to the rules[4]. But the issue is that the `nextcloud` module doesn't do this automatically, forcing me to run `systemd-tmpfiles --create` manually.

### Steps to reproduce

1. ```rm -rf <MY CONFIGURED NEXTCLOUD HOME DIRECTORY>```
2. ```sudo nixos-rebuild switch```
3. The error occurs and the directories are not created. The `nixos-rebuild` fails, and Nextcloud is not installed on the system.

### Expected behaviour

When bootstrapping, `nextcloud` module should automatically create every folder it wants to use.
The user should not ever have to manually run `systemd-tmpfiles --create`.

### Screenshots

_No response_

### Relevant log output
```console
[1]:
[root@jean:/etc/nixos]# nixos-rebuild switch 
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
Checking switch inhibitors... done
Installing Lanzaboote to "/boot"...
Collecting garbage...
Successfully installed Lanzaboote.
activating the configuration...
[agenix] creating new generation in /run/agenix.d/22
[agenix] decrypting secrets...
decrypting '/nix/store/b2pmh9dzlf7hwfg093l1f5ihpvjmprl7-maintenance_passwd.age' to '/run/agenix.d/22/maintenance_passwd'...
decrypting '/nix/store/v6m3ablxmxwy2pmclcw8mjzlzy0hndmx-maintenance_passwd_hash.age' to '/run/agenix.d/22/maintenance_passwd_hash'...
decrypting '/nix/store/pjx6826yabwjrszikis4hz43kmqkmr9q-nextcloud_db_passwd.age' to '/run/agenix.d/22/nextcloud_db_passwd'...
[agenix] symlinking new secrets to /run/agenix (generation 22)...
[agenix] removing old secrets (generation 21)...
[agenix] chowning...
setting up /etc...
reloading user units for maintenance...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service, nextcloud-update-db.service
warning: the following units failed: nextcloud-setup.service
× nextcloud-setup.service
     Loaded: loaded (/etc/systemd/system/nextcloud-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2026-07-03 15:46:53 IST; 274ms ago
 Invocation: 8bf79faf9fe8404c8a74240d3ba5bbb6
    Process: 33848 ExecStart=/nix/store/asravf93d4150zippsqllbnw0crrjagz-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 33848 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.5M
        CPU: 12ms

Jul 03 15:46:53 jean systemd[1]: Starting nextcloud-setup.service...
Jul 03 15:46:53 jean nextcloud-setup-start[33848]: /srv/nextcloud/config is not owned by user 'nextcloud'!
Jul 03 15:46:53 jean nextcloud-setup-start[33848]: Please check the logs via 'journalctl -u systemd-tmpfiles-setup'
Jul 03 15:46:53 jean nextcloud-setup-start[33848]: and make sure there are no unsafe path transitions.
Jul 03 15:46:53 jean nextcloud-setup-start[33848]: (https://nixos.org/manual/nixos/stable/#module-services-nextcloud-pitfalls-during-upgrade)
Jul 03 15:46:53 jean systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Jul 03 15:46:53 jean systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Jul 03 15:46:53 jean systemd[1]: Failed to start nextcloud-setup.service.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/4bqs52m3bkrhsy7k6yk3zqs4mnvm8a1f-nixos-system-jean-26.11.20260629.b5aa0fb/bin/switch-to-configuration switch' returned non-zero exit status 4.


[2]: Directory isn't even created:
[root@jean:/etc/nixos]# nix shell nixpkgs#tree -c tree /srv/nextcloud
/srv/nextcloud  [error opening dir]

0 directories, 0 files


[3]: The systemd-tmpfile rules seem to actually properly exist:
[root@jean:/etc/nixos]# systemd-tmpfiles --create --dry-run --prefix=/srv/nextcloud
Would create directory /srv/nextcloud
Would create directory /srv/nextcloud/config
Would create directory /srv/nextcloud/data
Would create directory /srv/nextcloud/store-apps
Would create symlink /srv/nextcloud/config/override.config.php -> /nix/store/c8l31ycc0wbssrd05l73z7hc65wg09a2-nextcloud-config.php

[4]: Manually running systemd-tmpfiles, and then running nixos-rebuild switch works:
[root@jean:/etc/nixos]# systemd-tmpfiles --create
/etc/tmpfiles.d/var.conf:14: Duplicate line for path "/var/log", ignoring.

[root@jean:/etc/nixos]# nixos-rebuild switch 
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
Checking switch inhibitors... done
Installing Lanzaboote to "/boot"...
Collecting garbage...
Successfully installed Lanzaboote.
activating the configuration...
[agenix] creating new generation in /run/agenix.d/26
[agenix] decrypting secrets...
decrypting '/nix/store/b2pmh9dzlf7hwfg093l1f5ihpvjmprl7-maintenance_passwd.age' to '/run/agenix.d/26/maintenance_passwd'...
decrypting '/nix/store/v6m3ablxmxwy2pmclcw8mjzlzy0hndmx-maintenance_passwd_hash.age' to '/run/agenix.d/26/maintenance_passwd_hash'...
decrypting '/nix/store/pjx6826yabwjrszikis4hz43kmqkmr9q-nextcloud_db_passwd.age' to '/run/agenix.d/26/nextcloud_db_passwd'...
[agenix] symlinking new secrets to /run/agenix (generation 26)...
[agenix] removing old secrets (generation 25)...
[agenix] chowning...
setting up /etc...
reloading user units for maintenance...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
the following new units were started: nextcloud-update-db.service
Done. The new configuration is /nix/store/4bqs52m3bkrhsy7k6yk3zqs4mnvm8a1f-nixos-system-jean-26.11.20260629.b5aa0fb
```
### Additional context

My complete nextcloud config. (exhaustive and contains irrelevant details)
```
{ config, pkgs, ... }:

{
  services.nextcloud = {
    config = {
      adminpassFile = config.age.secrets.maintenance_passwd.path;
      adminuser = "maintenance";
      dbtype = "sqlite";
    };
    configureRedis = true;
    enable = true;
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps)
        bookmarks
        calendar
        checksum
        contacts
        cookbook
        cospend
        dav_push
        deck
        forms
        groupfolders
        maps
        notes
        phonetrack
        previewgenerator
        richdocuments
        tasks
        uppush
        ;
    };
    extraAppsEnable = true;
    home = "/srv/nextcloud"; # RELEVANT
    hostName = "jean.home.arpa";
    imaginary.enable = true;
    maxUploadSize = "4G"; # this should be the amount of RAM available on your system. this is linked to cli.memoryLimit
    package = pkgs.nextcloud33;
    phpOptions = {
      "opcache.interned_strings_buffer" = "32"; # recommended to increase this from default 8 by nextcloud admin console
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

  # personal addition, irrelevant to the issue
  services.redis.servers.nextcloud = {
    save = [ ];
    appendOnly = false;
  };
}

```
A temporary fix: I add this to my configuration, next to `services.nextcloud`:
```
  systemd.tmpfiles.rules = [
    "d /srv/nextcloud 0750 nextcloud nextcloud"
    "d /srv/nextcloud/config 0750 nextcloud nextcloud"
  ];
```
This is really suspicious since it's just re-declaraing what is already in the `systemd-tmpfiles` rules, and I don't know why, but it works.
With this, I don't have to run `systemd-tmpfiles --create` manually either:
Log
```
[root@jean:/etc/nixos]# nixos-rebuild switch 
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
Checking switch inhibitors... done
Installing Lanzaboote to "/boot"...
Collecting garbage...
Successfully installed Lanzaboote.
stopping the following units: systemd-tmpfiles-resetup.service
activating the configuration...
[agenix] creating new generation in /run/agenix.d/27
[agenix] decrypting secrets...
decrypting '/nix/store/b2pmh9dzlf7hwfg093l1f5ihpvjmprl7-maintenance_passwd.age' to '/run/agenix.d/27/maintenance_passwd'...
decrypting '/nix/store/v6m3ablxmxwy2pmclcw8mjzlzy0hndmx-maintenance_passwd_hash.age' to '/run/agenix.d/27/maintenance_passwd_hash'...
decrypting '/nix/store/pjx6826yabwjrszikis4hz43kmqkmr9q-nextcloud_db_passwd.age' to '/run/agenix.d/27/nextcloud_db_passwd'...
[agenix] symlinking new secrets to /run/agenix (generation 27)...
[agenix] removing old secrets (generation 26)...
[agenix] chowning...
setting up /etc...
reloading user units for maintenance...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
starting the following units: systemd-tmpfiles-resetup.service
the following new units were started: nextcloud-update-db.service
Done. The new configuration is /nix/store/way71rmvzfnfym0h6y2mzqdrf2nc3lly-nixos-system-jean-26.11.20260629.b5aa0fb
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260629.b5aa0fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source`

### Notify maintainers

Paging @bachp @schneefux @globin @Ma27

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538078
