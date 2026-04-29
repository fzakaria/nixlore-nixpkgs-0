From: "BulbaWarrior" <BulbaWarrior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/blueman: blueman-applet systemd unit fails with bad-setting
Date: Wed, 29 Apr 2026 10:36:36 +0000
Message-ID: <514705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514705
X-GitHub-Login: BulbaWarrior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Currently, systemd-unit provided by the [module](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/desktops/blueman.nix#L34-L42) conflicts with the unit definitions provided by the package itself. This leads to `bad-setting` error from systemd and failure to start the service.

Although I'm not sure why service definitions from the package are installed automatically

The workaround is to disable applet in the module:
```
  services.blueman = {
    enable = true;
    withApplet = false;
  };
```

### Steps to reproduce

add the following to `configuration.nix`
```
services.blueman.enable = true;
```

### Expected behaviour

The service should start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```
❯ cat /etc/systemd/user/blueman-applet.service
[Unit]
Description=Bluetooth management applet

[Service]
Type=dbus
BusName=org.blueman.Applet
ExecStart=/nix/store/yjba7p5a8ddh0kax997gx3l1d1hr3aq7-blueman-2.4.6/bin/blueman-applet

~ 
❯ file /etc/systemd/user/blueman-applet.service
/etc/systemd/user/blueman-applet.service: symbolic link to /nix/store/yjba7p5a8ddh0kax997gx3l1d1hr3aq7-blueman-2.4.6/lib/systemd/user/blueman-applet.service

~ 
❯ nix why-depends /run/current-system/ /nix/store/yjba7p5a8ddh0kax997gx3l1d1hr3aq7-blueman-2.4.6/lib/systemd/user/blueman-applet.service
/nix/store/bfphg0y1hw2296j628rppfvrfk08j7ak-nixos-system-bbw-nix-26.05.20260427.1c3fe55
└───/nix/store/dbprvgz1s2n6yiipnqblgzbsqlpy93rl-system-path
    └───/nix/store/yjba7p5a8ddh0kax997gx3l1d1hr3aq7-blueman-2.4.6

~ 
❯ cat /etc/systemd/user/blueman-applet.service.d/overrides.conf 
[Unit]
Description=Blueman tray applet
PartOf=graphical-session.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/ixwkqnr01rip84cag4l410zrg4zdf167-glibc-locales-2.42-61/lib/locale/locale-archive"
Environment="PATH=/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin:/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/bin:/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/bin:/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/bin:/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/bin:/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/sbin:/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/sbin:/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/sbin:/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/sbin:/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/sbin"
Environment="TZDIR=/nix/store/cxjmhdbpy3bk12jc6lwpmcvlas76a7zm-tzdata-2026a/share/zoneinfo"
ExecStart=/nix/store/yjba7p5a8ddh0kax997gx3l1d1hr3aq7-blueman-2.4.6/bin/blueman-applet
Restart=on-failure

[Install]
WantedBy=graphical-session.target

~ 
❯ file /etc/systemd/user/blueman-applet.service.d/overrides.conf
/etc/systemd/user/blueman-applet.service.d/overrides.conf: symbolic link to /nix/store/1mj25av84135mpax26x7slxslzgy2fgr-unit-blueman-applet.service/blueman-applet.service

~ 
❯ nix why-depends /run/current-system/ /nix/store/1mj25av84135mpax26x7slxslzgy2fgr-unit-blueman-applet.service/blueman-applet.service
/nix/store/bfphg0y1hw2296j628rppfvrfk08j7ak-nixos-system-bbw-nix-26.05.20260427.1c3fe55
└───/nix/store/hhn9qj38j21mhmygc8dg1fpm4mjalvj0-etc
    └───/nix/store/xm58v2xg1v10kjy37lqxyp0xy7h1zwwy-user-units
        └───/nix/store/1mj25av84135mpax26x7slxslzgy2fgr-unit-blueman-applet.service

~ 
❯ 
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514705
