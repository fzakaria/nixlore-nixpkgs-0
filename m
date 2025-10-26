From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.gnupg: doesn't add pinentry-qt to environment.systemPackages
Date: Sun, 26 Oct 2025 05:01:27 +0000
Message-ID: <455719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455719
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I use `programs.gnupg` without `home-manager` and mostly lock the
`gpg-agent.conf` to loading from `/etc/gnupg/gpg-agent.conf`

However, it doesn't add `pkgs.pinentry-qt` to `/run/currentsystem/sw/bin`. 

- `ssh -vvvv -T git@github.com` shows pkcs lib issues. it halts immediately.
- `pcsc_scan` and `ykman info` both show the reader via USB
- `disable-ccid` has no effect, though I'd like to remove it
- FIDO2 works

I also checked `/nix/store/$result/sw/bin/pinentry*`, which now shows it there since I added `pkgs.pinentry-qt`

- `/nix/store/sws8hkfjlnmmbnr9r1lla2vr0da9dip3-gnupg-2.4.8/bin/pinentry` doesn't exist. that has the same path as the programs in `programs.gnupg`.
- `/nix/store/4y3vl21xs3syydrmwhad1b8cnlj0acgn-pinentry-qt-1.3.2/bin/pinentry-qt` is what I get for `readlink $(which pinentry-qt)` after adding `pkgs.pinentry-qt`

This is similar to #390319

``` shell
journalctl --user -p7 -xb -u gpg-agent.service # shows that it reads both configs.

# Oct 26 00:03:41 myhost systemd[2945]: Stopped GnuPG cryptographic agent and passphrase cache.
# Oct 26 00:03:41 myhost systemd[2945]: Started GnuPG cryptographic agent and passphrase cache.
# Oct 26 00:03:41 myhost gpg-agent[1649426]: gpg-agent (GnuPG) 2.4.8 starting in supervised mode.
# Oct 26 00:03:41 myhost gpg-agent[1649426]: using fd 3 for std socket (/run/user/1000/gnupg/S.gpg-agent)
# Oct 26 00:03:41 myhost gpg-agent[1649426]: using fd 4 for ssh socket (/run/user/1000/gnupg/S.gpg-agent.ssh)
# Oct 26 00:03:41 myhost gpg-agent[1649426]: listening on: std=3 extra=-1 browser=-1 ssh=4
# Oct 26 00:11:09 myhost gpg-agent[1649426]: SIGHUP received - re-reading configuration and flushing cache
# Oct 26 00:11:09 myhost gpg-agent[1649426]: reading options from '/etc/gnupg/gpg-agent.conf'
# Oct 26 00:11:09 myhost gpg-agent[1649426]: reading options from '/home/dc/.gnupg/gpg-agent.conf'
```

`gpgconf` shows that `pinentry-program` is missing

``` shell
gpgconf --list-options gpg-agent \
  | grep -i pinentry 

# Pinentry:1:1:Options controlling the PIN-Entry:0:0::::
# no-allow-loopback-pinentry:8:2:disallow caller to override the pinentry:0:0::::1
# pinentry-timeout:8:1:set the Pinentry timeout to N seconds:3:3:N:::
# allow-emacs-pinentry:8:1:allow passphrase to be prompted through Emacs:0:0::::
```

Changing a setting and reloading with `gpg-connect-agent reloadagent /bye`

```shell
sed -i -E 's/(default-cache-ttl )[0-9]+/\1 420/g' ~/.gnupg/gpg-agent.conf
```

Does show that it reads the new setting:

```shell
gpgconf --list-options gpg-agent | grep -i default-cache-ttl

# default-cache-ttl:24:0:expire cached PINs after N seconds:3:3:N:600::420
# default-cache-ttl-ssh:24:1:expire SSH keys after N seconds:3:3:N:1800::
```

I have run into issues with sockets, but I checked those with 

`systemctl --user list-dependencies gpg-agent.service`

Sometimes I need to restart my computer. Usually that fixes it, but idk here.
Also, I'd rather just be able to restart everything



### Steps to reproduce

- Set a config like below for a NixOS system. 
- I set `GPG_TTY` in the `.bashrc` phase, so it's `/dev/pts/N`
- Try to use `gpg` or `ssh`

```nix
{ pkgs, ... }: {
  programs.gnupg = {
    agent = {
      enable = true;
      enableSSHSupport = true;

      # https://github.com/NixOS/nixpkgs/blob/eb6fbcf24f82bfef9c8cae5d2d4018fbe972fe8f/nixos/modules/programs/gnupg.nix#L215
      #
      # - doesn't end up in /run/current-system/sw/bin
      # - so if you override the GNUPGHOME/gpg-agent.conf, it's unavailable
      pinentryPackage = pkgs.pinentry-qt;

      settings = {
        no-allow-external-cache = "";
        no-allow-mark-trusted = "";
        default-cache-ttl = 60;
        keep-display = "";
      };
    };
    dirmngr.enable = false; # really, idk whether I need this or what the consequences are ... SMH
  };

  # adding pinentry here doesn't help... also, gpgconf shows the default values where pinentry-program path is hard-coded
  environment.systemPackages = [ pkgs.pcsc-tools pkgs.opensc pkgs.pinentry-qt ];
}
```

### Expected behaviour

GPG should sign things and make keys available

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20251020.cb82756`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/pv11fms46b44vv50nvi3l1ckjdlrm6lf-source`

### Notify maintainers

@taikx4 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455719
