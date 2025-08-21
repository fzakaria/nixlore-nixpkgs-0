From: "thefeiter" <thefeiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud30: Forms page is blank
Date: Thu, 21 Aug 2025 19:29:59 +0000
Message-ID: <435644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435644
X-GitHub-Login: thefeiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The extraApp called forms displays as blank.
This also is broken on nextcloud31.
Rest of the site is working fine.

### Steps to reproduce
```nix
containers.nextcloud = {
    autoStart = true;
    privateNetwork = false;
    bindMounts."/etc/resolv.conf".isReadOnly = true;
    config =
      {
        config,
        pkgs,
        lib,
        ...
      }:
      {

        system.stateVersion = "25.05";
        networking.useDHCP = false;

        services.nextcloud = {
          enable = true;
          package = pkgs.nextcloud30;
          hostName = hostName;
          database.createLocally = true;
          config.adminpassFile = ----;
          config.dbtype = "mysql"; # connectet via socket
          extraApps = {
            cospend = pkgs.fetchNextcloudApp {
              sha256 = "sha256-rfbmlxiZ0sQxidFZ68/icFzHmLoYxLAmH20Nejj1Hv8=";
              url = "https://github.com/julien-nc/cospend-nc/releases/download/v3.0.11/cospend-3.0.11.tar.gz";
              license = "agpl3Only";
            };
            forms = pkgs.fetchNextcloudApp {
              sha256 = "sha256-GHVz95r26pO5kfHVVSPRHuIpJdOAnKe4l969x3Icjng=";
              url = "https://github.com/nextcloud/forms/archive/refs/tags/v5.1.2.tar.gz";
              license = "agpl3Only";
            };
            user_migration = pkgs.fetchNextcloudApp {
              sha256 = "sha256-ZVd3wwgPmHLouAaBdCddkqB7iwDeWTVV4c7tVIlt9Pc=";
              url = "https://github.com/nextcloud/user_migration/archive/refs/tags/v8.0.0.tar.gz";
              license = "agpl3Only";
            };
            # Instead of using pkgs.nextcloud28Packages.apps,
            # we'll reference the package version specified above
            inherit (config.services.nextcloud.package.packages.apps)

              contacts
              calendar
              tasks
              notes
              deck
              polls

              ;
          };
          extraAppsEnable = true;

        };

        services.nginx = {
          virtualHosts."${config.services.nextcloud.hostName}".listen = [
            {
              addr = "[::1]"; # "127.0.0.1";
              port = port;
            }
          ];
        };

        services.mysql = {
          enable = true;
          package = pkgs.mariadb;
        };
        services.mysql.settings.mysqld.port = db_port;

      };
  };
```
Then navigate to nextcloud.host.tld/apps/forms (after login with root user).

Forms Apps page is blank.

### Expected behaviour

You can see the forms page as intended.

### Screenshots

https://github.com/user-attachments/assets/8520a79c-9c12-406c-94ae-1ddd47f352a7

### Relevant log output
```console

```
### Additional context

Problem seems to be the same as https://github.com/NixOS/nixpkgs/issues/277206

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 25.05 (Warbler), 25.05.808437.48f4c982de68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/0kxzj82jdddmbbjykgpmrwzvkyv36qn1-nixos-25.05/nixos`

```
### Notify maintainers

@bachp @britter @dotlambda @Ma27 @provokateurin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435644
