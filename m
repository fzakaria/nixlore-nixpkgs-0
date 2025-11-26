From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: preload: Not doing anything?
Date: Wed, 26 Nov 2025 22:27:56 +0000
Message-ID: <465407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465407
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05

### Describe the bug

I have enabled preload, but I don't think it does anything. 

If I include
```
       services.preload.enable = true; 
       systemd.services.preload.serviceConfig.EnvironmentFile = [ (
            pkgs.writeText "preload" ''
                    PRELOAD_OPTS="--verbose 9 -d"
                '') ];
```
in my config, `journalctl -ef preload` only ever outputs
```
Nov 26 17:34:25 duality preload[43551]: persistent state stats:
Nov 26 17:34:25 duality preload[43551]: preload time = 168310
Nov 26 17:34:25 duality preload[43551]: num exes = 0
Nov 26 17:34:25 duality preload[43551]: num bad exes = 0
Nov 26 17:34:25 duality preload[43551]: num maps = 0
Nov 26 17:34:25 duality preload[43551]: runtime state stats:
Nov 26 17:34:25 duality preload[43551]: num running exes = 0
Nov 26 17:34:25 duality preload[43551]: [Wed Nov 26 17:34:25 2025] state log dump done
Nov 26 17:34:25 duality preload[43551]: [Wed Nov 26 17:34:25 2025] state scanning end
Nov 26 17:34:25 duality preload[43551]: [Wed Nov 26 17:34:25 2025] state predicting begin
Nov 26 17:34:25 duality preload[43551]: [Wed Nov 26 17:34:25 2025] 154150kb available for preloading, using 0kb of it
Nov 26 17:34:25 duality preload[43551]: [Wed Nov 26 17:34:25 2025] nothing to readahead
Nov 26 17:34:25 duality preload[43551]: [Wed Nov 26 17:34:25 2025] state predicting end
Nov 26 17:34:35 duality preload[43551]: [Wed Nov 26 17:34:35 2025] state updating begin
Nov 26 17:34:35 duality preload[43551]: [Wed Nov 26 17:34:35 2025] state updating end
```
etc. I have found one potential bug regarding the configuration, the `preload.conf` that comes with the package has the stock lines
```
mapprefix = /usr/;/lib;/var/cache/;!/
exeprefix = !/usr/sbin/;!/usr/local/sbin/;/usr/;!/
```
which are FHS style and appear to specifically exclude the `/nix/store` from preloading through the default negative match on `/`. But even if I change them to 
```
mapprefix = /nix/store/;/usr/;/lib;/var/cache/;!/
exeprefix = /nix/store/;!/usr/sbin/;!/usr/local/sbin/;/usr/;!/
```
I get the same result. Has this been successfully tested?


### Steps to reproduce

As above, modify config and use journalctl.

### Expected behaviour

preload should log that running applications are detected/files are getting dpreloaded

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.20251113.3acb677`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/zb9wscd33psnx104xs09qf5y0pn6ijah-source`

### Notify maintainers

@LDprg 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)g

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465407
