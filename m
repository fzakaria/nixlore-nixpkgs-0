From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: /etc/ssh/authorized_keys.d/%u should be created even if services.openssh.enable = false
Date: Mon, 20 Apr 2026 13:48:32 +0000
Message-ID: <511741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511741
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I am using SSH agent auth for passwordless sudo.

My config looks like this:
```
{
  users.users."myuser".openssh.authorizedKeys.keys = [
  "ssh-rsa AAAAB3..... mykey"
  ];

  security.pam.sshAgentAuth.enable = true;
  security.pam.services.sudo.sshAgentAuth = true;
}
```

This works great in combination with `services.openssh.enable = true`,
but on the machines where i don't need a listening openssh daemon and have
```
  environment.systemPackages = with pkgs; [openssh];
  services.openssh.enable = false;
```

 the `/etc/ssh/authorized_keys.d/` directory remains empty, which interfers with the operation of ssh agent auth.

A workaround on those hosts is to create the file manually:

```
  # probably because of a bug (?) on this host you manually have to create this file for
  # security.pam.sshAgentAuth to work
  environment.etc."ssh/authorized_keys.d/myuser" = {
    mode = "0444";
    text = "ssh-rsa AAAAB3..... mykey"
  };
```
but now the configuration is redundant and an ugly hack.

Another workaround would be to leave the sshd service enabled but block all incoming connections or block it at the nixos-firewall. But this is also ugly.



### Steps to reproduce

Use the above setting. SSH agent auth based sudo should work. As soon as you disable the SSHD service, which should be independent of the ssh client, the auth stops working.

### Expected behaviour

The file `/etc/ssh/authorized_keys.d/myuser` should be created as long as `users.users."myuser".openssh.authorizedKeys.keys` is set, regardless of the setting of `services.openssh.enable`.

Alternatively create the `/etc/ssh/authorized_keys.d/*` files only if at least one of `security.pam.services.sudo.sshAgentAuth` or `services.openssh.enable` is `true`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.21, NixOS, 25.11 (Xantusia), 25.11.20260407.4e92bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/85f9midijl8vwcf3qs9pmf3s5n13s5nc-source`


### Notify maintainers

@philiptaron @numinit @dasJ @Conni2461 @helsinki-Jo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511741
