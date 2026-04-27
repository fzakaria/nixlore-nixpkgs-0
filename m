From: "bluemonk" <bluemonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/qbittorrent: ProtectHome=yes prevents the config file from be installed in the home directory
Date: Mon, 27 Apr 2026 21:25:20 +0000
Message-ID: <514206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514206
X-GitHub-Login: bluemonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`ProtectHome=yes` in the qbittorrent systemd service unit prevents the configuration to be installed in a user's home directory.

### Steps to reproduce

Example config:

```nix
  services.qbittorrent = {
    enable = true;
    user = "user";
    group = "users";
    profileDir = "/home/user/qBittorrent";
};
```

Upon activation, the systemd unit fails with the following error:
```
install[14522]: install: cannot create directory '/home': Permission denied
systemd[1]: qbittorrent.service: Control process exited, code=exited, status=1/FAILURE
```



### Expected behaviour

The `ExecStartPre` directive correctly installs the generated `qBittorrent.conf` file in the specified directory.

### Screenshots

_No response_

### Relevant log output

```console
install[14522]: install: cannot create directory '/home': Permission denied
systemd[1]: qbittorrent.service: Control process exited, code=exited, status=1/FAILURE
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05.20260423.01fbdee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/jzd9vz08h5b7s3rgxzpw28mpw4rxk2ra-source`

### Notify maintainers

@fsnkty 
@undefined-landmark 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514206
