From: "jneem" <jneem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brscan4: scanimage crashes with SIGABRT
Date: Mon, 15 Dec 2025 19:10:22 +0000
Message-ID: <471104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471104
X-GitHub-Login: jneem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have a Brother scanner, and attempted to enable it with

```
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.brscan4 ];
  };
```

But now, running `scanimage -L` (or `simple-scan`) always fails with SIGABRT, and the message

```
bugchk_free(ptr=(nil))@modelinf.c(464)
```

The error occurs even if the printer is disconnected.

### Steps to reproduce

1. Enable sane with brscan4, with the configuration `hardware.sane = { enable = true; extraBackends = [ pkgs.brscan4 ]; };`
2. run `scanimage -L` (or `sudo scanimage -L` if your user is not in the `scanner` group)

### Expected behaviour

It shouldn't crash

### Screenshots

_No response_

### Relevant log output

```console
SANE_DEBUG_DLL=3 scanimage -L
[13:09:07.115776] [sanei_debug] Setting debug level of dll to 3.
[13:09:07.115816] [dll] sane_init: SANE dll backend version 1.0.13 from sane-backends 1.4.0
[13:09:07.115837] [dll] sane_init/read_dlld: using config directory `/etc/sane-config/dll.d'
[13:09:07.115860] [dll] add_backend: adding backend `net'
[13:09:07.115866] [dll] add_backend: adding backend `abaton'
[13:09:07.115871] [dll] add_backend: adding backend `agfafocus'
[13:09:07.115877] [dll] add_backend: adding backend `apple'
[13:09:07.115882] [dll] add_backend: adding backend `artec'
[13:09:07.115887] [dll] add_backend: adding backend `artec_eplus48u'
[13:09:07.115892] [dll] add_backend: adding backend `as6e'
[13:09:07.115897] [dll] add_backend: adding backend `avision'
[13:09:07.115903] [dll] add_backend: adding backend `bh'
[13:09:07.115908] [dll] add_backend: adding backend `canon'
[13:09:07.115913] [dll] add_backend: adding backend `canon630u'
[13:09:07.115918] [dll] add_backend: adding backend `canon_dr'
[13:09:07.115924] [dll] add_backend: adding backend `canon_lide70'
[13:09:07.115929] [dll] add_backend: adding backend `cardscan'
[13:09:07.115936] [dll] add_backend: adding backend `coolscan'
[13:09:07.115941] [dll] add_backend: adding backend `coolscan3'
[13:09:07.115947] [dll] add_backend: adding backend `dell1600n_net'
[13:09:07.115952] [dll] add_backend: adding backend `dmc'
[13:09:07.115957] [dll] add_backend: adding backend `epjitsu'
[13:09:07.115963] [dll] add_backend: adding backend `epson2'
[13:09:07.115969] [dll] add_backend: adding backend `epsonds'
[13:09:07.115974] [dll] add_backend: adding backend `escl'
[13:09:07.115981] [dll] add_backend: adding backend `fujitsu'
[13:09:07.115987] [dll] add_backend: adding backend `genesys'
[13:09:07.115993] [dll] add_backend: adding backend `gt68xx'
[13:09:07.115998] [dll] add_backend: adding backend `hp'
[13:09:07.116005] [dll] add_backend: adding backend `hp3500'
[13:09:07.116010] [dll] add_backend: adding backend `hp3900'
[13:09:07.116015] [dll] add_backend: adding backend `hp4200'
[13:09:07.116021] [dll] add_backend: adding backend `hp5400'
[13:09:07.116026] [dll] add_backend: adding backend `hp5590'
[13:09:07.116032] [dll] add_backend: adding backend `hpljm1005'
[13:09:07.116037] [dll] add_backend: adding backend `hpsj5s'
[13:09:07.116042] [dll] add_backend: adding backend `hs2p'
[13:09:07.116047] [dll] add_backend: adding backend `ibm'
[13:09:07.116052] [dll] add_backend: adding backend `kodak'
[13:09:07.116057] [dll] add_backend: adding backend `kodakaio'
[13:09:07.116062] [dll] add_backend: adding backend `kvs1025'
[13:09:07.116067] [dll] add_backend: adding backend `kvs20xx'
[13:09:07.116072] [dll] add_backend: adding backend `kvs40xx'
[13:09:07.116077] [dll] add_backend: adding backend `leo'
[13:09:07.116082] [dll] add_backend: adding backend `lexmark'
[13:09:07.116087] [dll] add_backend: adding backend `ma1509'
[13:09:07.116093] [dll] add_backend: adding backend `magicolor'
[13:09:07.116098] [dll] add_backend: adding backend `matsushita'
[13:09:07.116103] [dll] add_backend: adding backend `microtek'
[13:09:07.116108] [dll] add_backend: adding backend `microtek2'
[13:09:07.116114] [dll] add_backend: adding backend `mustek'
[13:09:07.116119] [dll] add_backend: adding backend `mustek_usb'
[13:09:07.116126] [dll] add_backend: adding backend `mustek_usb2'
[13:09:07.116132] [dll] add_backend: adding backend `nec'
[13:09:07.116138] [dll] add_backend: adding backend `niash'
[13:09:07.116144] [dll] add_backend: adding backend `pie'
[13:09:07.116150] [dll] add_backend: adding backend `pieusb'
[13:09:07.116155] [dll] add_backend: adding backend `pint'
[13:09:07.116160] [dll] add_backend: adding backend `pixma'
[13:09:07.116165] [dll] add_backend: adding backend `plustek'
[13:09:07.116172] [dll] add_backend: adding backend `qcam'
[13:09:07.116177] [dll] add_backend: adding backend `ricoh'
[13:09:07.116182] [dll] add_backend: adding backend `ricoh2'
[13:09:07.116187] [dll] add_backend: adding backend `rts8891'
[13:09:07.116195] [dll] add_backend: adding backend `s9036'
[13:09:07.116200] [dll] add_backend: adding backend `sceptre'
[13:09:07.116205] [dll] add_backend: adding backend `sharp'
[13:09:07.116210] [dll] add_backend: adding backend `sm3600'
[13:09:07.116216] [dll] add_backend: adding backend `sm3840'
[13:09:07.116221] [dll] add_backend: adding backend `snapscan'
[13:09:07.116227] [dll] add_backend: adding backend `sp15c'
[13:09:07.116232] [dll] add_backend: adding backend `tamarack'
[13:09:07.116238] [dll] add_backend: adding backend `teco1'
[13:09:07.116243] [dll] add_backend: adding backend `teco2'
[13:09:07.116248] [dll] add_backend: adding backend `teco3'
[13:09:07.116255] [dll] add_backend: adding backend `u12'
[13:09:07.116261] [dll] add_backend: adding backend `umax'
[13:09:07.116268] [dll] add_backend: adding backend `umax1220u'
[13:09:07.116274] [dll] add_backend: adding backend `v4l'
[13:09:07.116279] [dll] add_backend: adding backend `xerox_mfp'
[13:09:07.116284] [dll] add_backend: adding backend `brother4'
[13:09:07.116297] [dll] sane_get_devices
[13:09:07.116303] [dll] load: searching backend `brother4' in `/etc/sane-libs:/nix/store/4k8imqijn3z8rkkp2ffw15m6kn8fcg96-sane-backends-1.4.0/lib/sane'
[13:09:07.116316] [dll] load: dlopen()ing `/etc/sane-libs/libsane-brother4.so.1'
[13:09:07.116425] [dll] init: initializing backend `brother4'
bugchk_free(ptr=(nil))@modelinf.c(464)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251205.f61125a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jneeman/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jneeman/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jneeman/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jneeman/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source`

### Notify maintainers

    @jraygauthier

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471104
