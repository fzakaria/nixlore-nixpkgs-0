From: "kalken" <kalken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Tue, 24 Mar 2026 17:22:11 +0000
Message-ID: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103
X-GitHub-Login: kalken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It seems like the configuration changes of the current qbittorrent service never updates when configuration option serverConfig changes. To get it updated, i have to manually stop the service, remove the qBittorrent.conf, change the configuration and rebuild.

### Steps to reproduce

Change any option in services.qbittorrent.serverConfig
nixos-rebuild switch
cat /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf
configuration does not change.

### Expected behaviour

when i rebuild or even just restart the service i would expect the configuration for services.qbittorrent.serverConfig to be used when starting the service

considering that qbittorrent binary writes its changes to the configuration while its running or when it stops it might be a better solution to do something like:

```
serviceConfig = {
  Type = "simple";
  ExecStartPre = mkIf (cfg.serverConfig != { }) [
    ("+" + toString (pkgs.writeShellScript "qbittorrent-copy-config" ''
      cp ${configFile} ${cfg.profileDir}/qBittorrent/config/qBittorrent.conf
      chown ${cfg.user}:${cfg.group} ${cfg.profileDir}/qBittorrent/config/qBittorrent.conf
      chmod 600 ${cfg.profileDir}/qBittorrent/config/qBittorrent.conf
    ''))
  ];
  User = cfg.user;
  # ... rest of serviceConfig
```

that would reflect the declarative changes even on systemctl restart qbittorrent.service

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260321.6c9a78c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source`

### Notify maintainers
@K900 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/503103
