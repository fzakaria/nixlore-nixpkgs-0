From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/samba: Failed to smbc_opendir: Permission denied
Date: Tue, 27 Jan 2026 15:52:05 +0000
Message-ID: <484415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484415
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I'm trying to connect to my samba folder (from my university) via `smb://stockage.myuniv.fr/scanfolder/myname/` in Dolphin. But after typing my (verified) password, it fails with an error:
```
janv. 27 16:17:10 bestosprec smbnotifier[633908]: -- Failed to smbc_opendir: Permission denied
```
This procedure works on a different (non-NixOs) computer, hence I suspect here a NixOS bug.

I also tried to mount it via command line:
```
$ mount -t cifs -o username=myname,domain=myuniv.fr //stockage.myuniv.fr/scan/myname /mnt/scan/
```
and it works, so it seems to be KDE-specific.

### Steps to reproduce

Type in the URL-bar of Dolphin: `smb://stockage.myuniv.fr/scanfolder/myname/` (sorry, can't provide my credential for obvious reasons). Enter your credential, and see the bug.

My samba configuration contains:
```
{ pkgs, config, ... }: {
  services.samba = {
    package = pkgs.samba4Full;
    # ^^ `samba4Full` is compiled with avahi, ldap, AD etc support (compared to the default package, `samba`
    usershares.enable = true;
    enable = true;
    openFirewall = true;
  };

  services.samba-wsdd = {
    enable = true;
    discovery = true;
    openFirewall = true;
  };

 ### Share to others in the network
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    publish = {
      enable = true;
      userServices = true;
    };
  };  
}
```

### Expected behaviour

Login should be successful

### Screenshots

_No response_

### Relevant log output

```console
janv. 27 16:17:10 bestosprec smbnotifier[633908]: -- Failed to smbc_opendir: Permission denied
```

### Additional context

See also https://discourse.nixos.org/t/samba-failed-to-smbc-opendir-permission-denied/74765

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`



### Notify maintainers


@NixOS/qt-kde @K900 @bjornfor @Mic92 (pinging the last editor of the samba module)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484415
