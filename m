From: "anicolao" <anicolao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: deletion service creates corrupt sqlite database
Date: Thu, 07 Aug 2025 22:07:55 +0000
Message-ID: <431856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431856
X-GitHub-Login: anicolao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am trying to create an SD Card image that contains a preconfigured pihole setup. Unfortunately on first boot, an empty file is created in `/var/lib/pihole-FTL.db`. 


### Steps to reproduce

Here's the relevant fragment of my configuration:

```
  systemd.services.pihole-ftl.after = [ "openssh.service" ];
  systemd.services.pihole-ftl-log-deleter.requires = [ "pihole-ftl.service" ];
  services.pihole-ftl = {
    enable = true;
    openFirewallDNS = true;
    openFirewallDHCP = true;
    queryLogDeleter.enable = true;
    lists = [
      {
        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
        # Alternatively, use the file from nixpkgs. Note its contents won't be
        # automatically updated by Pi-hole, as it would with an online URL.
        # url = "file://${pkgs.stevenblack-blocklist}/hosts";
        description = "Steven Black's unified adlist";
      }
    ];
    settings = {
      dns = {
        domainNeeded = true;
        expandHosts = true;
        interface = "end0";
        listeningMode = "BIND";
        upstreams = ["8.8.8.8"];
      };
      dhcp = {
        active = false;
      };
```

I believe that the query log deleter (`pihole-ftl-log-deleter-start`) is running before `pihole-ftl` is set up, because when I run the equivalent command by hand it fails and leaves behind a size 0 database file. Then when `pihole-ftl` tries to set up for the first time, it fails because of the invalid database. 

As you can see above, I tried to work around this by running that service only after the other service, but that didn't work:
```
[root@pihole:/nix/store]# cd /var/lib/pihole

[root@pihole:/var/lib/pihole]# ls -la
total 13044
drwx-w----  3 pihole pihole     4096 Aug  6 15:44 .
drwxr-xr-x 10 root   root       4096 Aug  6 16:00 ..
drwxr-xr-x  2 pihole pihole     4096 Aug  6 15:44 gravity_backups
-rw-rw-r--  1 pihole pihole 13242368 Aug  6 15:44 gravity.db
-rw-rw-r--  1 pihole pihole   102400 Aug  6 15:44 gravity_old.db
-rw-r-----  1 pihole pihole        0 Aug  6 15:43 pihole-FTL.db
```

so perhaps the script itself needs to be fixed to test for the db's existance first?

### Expected behaviour

pihole-ftl should start successfully rather than failing to read the database. The web UI should show query logs based on records in the DB.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
> nix-shell -p nix-info --run "nix-info -m"                                                                                        
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250804.cab7782`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/cxm2pydim6pkc7nh5qkbl7q21ipp5bmz-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/431856
