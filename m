From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kmscon: systemd and dbus not present in session after login
Date: Thu, 04 Jun 2026 18:50:13 +0000
Message-ID: <528069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528069
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

after https://github.com/NixOS/nixpkgs/commit/9b9e0a021a032012a9f4fa072fcc44a1a54f8ef1 I migrated my configuration to the following updated the system and when I log in `systemctl --user status` complains that the `XDG_RUNTIME_DIR` and an associated dbus variable are not set. 

In the logs I don't see the expected pam messages or systemd messages i'd associate with a user session. 

The pam config in `/etc/pam.d/kmscon` exists, seems ok (and contains a an optional reference to the `systemd` module, that I would think should make sure the expected stuff works. I don't however see log messages associated with that pam policy being applied on login

Home Manager also complains (in the system journal) that it can't find a running systemd and skips service restarts.

### Steps to reproduce

enable kmscon with the following settings:

```
  fonts.packages = with pkgs; [
    julia-mono
  ];
  hardware.graphics.enable = true;
  services.kmscon = {
    enable = true;
    config = {
      font-size = 16;
      font-name = "JuliaMono";
      hwaccel = true;
    };
  };
```

then login in via kmscon.

### Expected behaviour

The session should contain valid references to systemd-user and `systemctl --user status` should output the sessions status as before the change. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11.20260604.8e689a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h0z6l2dpazrqiai1mnycrrvbafjqmpdm-lix-2.94.2/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/nnislg15kp14ihy164iazkbjw3h0ksx1-source`

### Notify maintainers

@ccicnce113424

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528069
