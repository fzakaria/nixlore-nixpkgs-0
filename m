From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.nextcloud.notify_push: push server can't connect to the Nextcloud server
Date: Mon, 16 Mar 2026 03:39:18 +0000
Message-ID: <500282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500282
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Adding notify_push to already working Nextcloud instance. 
```
notify_push.enable = true;
notify_push.bendDomainToLocalhost = true;
```
Rebuild and got:
```
Mar 16 10:09:37 neovi nextcloud-occ[1348777]: ✓ push server can load mount info from database
Mar 16 10:09:37 neovi nextcloud-occ[1348777]: 🗴 push server can't connect to the Nextcloud server
Mar 16 10:09:37 neovi nextcloud-occ[1348777]:   Client error: 403 Forbidden
```
in nextcloud-notify_push_setup.service

I've tried adding localhost, 127.0.0.1and ::1 to trusted_domains and trusted_proxies with no avail.
Problem occurs with default nginx module and with custom caddy.

### Steps to reproduce

```
services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud32;
    hostName = "your own";
    home = "your own";
    autoUpdateApps.enable = true;
    database.createLocally = true;
    maxUploadSize = "4G";
    https = true;
    notify_push.enable = true;
    notify_push.bendDomainToLocalhost = true;
    settings = {
      overwriteprotocol = "https";
      default_phone_region = "RU";
      maintenance_window_start = 5;
      log_type = "file";
      trusted_domains = [ "localhost" ];
      trusted_proxies = [ "127.0.0.1" "::1" ];
      overwriteCliUrl = "your own";
#      mail_smtpmode = "sendmail";
#      mail_sendmailmode = "pipe";
    };
    phpOptions."opcache.interned_strings_buffer" = "16";
    config = {
      dbtype = "pgsql";
    };
    poolSettings = {
      pm = "dynamic";
      "pm.max_children" = "200";
      "pm.max_requests" = "500";
      "pm.max_spare_servers" = "50";
      "pm.min_spare_servers" = "10";
      "pm.start_servers" = "20";
      "pm.status_path" = "/status";
    };
  };

  services.nginx.virtualHosts.${config.services.nextcloud.hostName} = {
    forceSSL = true;
    enableACME = true;
  };
```

### Expected behaviour

Notify_push pass config and self-test.

### Screenshots

_No response_

### Relevant log output

```console
Log from nextcloud-notify_push_setup.service


Mar 16 10:09:36 neovi systemd[1]: Starting nextcloud-notify_push_setup.service...
Mar 16 10:09:37 neovi nextcloud-occ[1348777]: ✓ redis is configured
Mar 16 10:09:37 neovi nextcloud-occ[1348777]: ✓ push server is receiving redis messages
Mar 16 10:09:37 neovi nextcloud-occ[1348777]: ✓ push server can load mount info from database
Mar 16 10:09:37 neovi nextcloud-occ[1348777]: 🗴 push server can't connect to the Nextcloud server
Mar 16 10:09:37 neovi nextcloud-occ[1348777]:   Client error: 403 Forbidden
Mar 16 10:09:37 neovi systemd[1]: nextcloud-notify_push_setup.service: Main process exited, code=exited, status=1/FAILURE
Mar 16 10:09:37 neovi systemd[1]: nextcloud-notify_push_setup.service: Failed with result 'exit-code'.
Mar 16 10:09:42 neovi systemd[1]: nextcloud-notify_push_setup.service: Scheduled restart job, restart counter is at 5.
Mar 16 10:09:42 neovi systemd[1]: nextcloud-notify_push_setup.service: Start request repeated too quickly.
Mar 16 10:09:42 neovi systemd[1]: nextcloud-notify_push_setup.service: Failed with result 'exit-code'.
Mar 16 10:09:42 neovi systemd[1]: Failed to start nextcloud-notify_push_setup.service.
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.7608.e9f278faa1d0`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- channels(root): `"nixos-25.11"`
- nixpkgs: `/nix/store/0hnnmwsmjyp8maffw4kvg4v9msyyxqvk-nixos-25.11/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500282
