From: "iawaknahc" <iawaknahc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bash: LS_COLORS should be respected if set
Date: Mon, 16 Feb 2026 11:30:28 +0000
Message-ID: <491002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491002
X-GitHub-Login: iawaknahc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I would like to allow a connecting SSH client to set LS_COLORS so I have this configuration.

```
  services.openssh.enable = true;
  services.openssh.settings = {
    AcceptEnv = [ "LS_COLORS" ];
  };
```

However, LS_COLORS does not appear to match the value in my local shell session. After some debugging, I found that `programs.bash.enableLsColors` and `programs.zsh.enableLsColors` are true by default. And they unconditionally call `eval "$(dircolors -b)"` as seen in https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/programs/bash/ls-colors.nix#L26 and https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/programs/zsh/zsh.nix#L281 This will override LS_COLORS set by the connecting SSH client.

Now I settle with the following configuration to turn off enableLsColors.

```
  services.openssh.enable = true;
  services.openssh.settings = {
    AcceptEnv = [ "LS_COLORS" ];
  };
  programs.bash.enableLsColors = false;
  programs.zsh.enableLsColors = false;
```

My question is, would it be a good idea to check LS_COLORS is defined before calling `eval "$(dircolors -b)"`?

### Steps to reproduce

1. Use the following configuration

```
  services.openssh.enable = true;
  services.openssh.settings = {
    AcceptEnv = [ "LS_COLORS" ];
  };
```

2. Connect to this machine with a SSH client configured to send LS_COLORS
3. Run `env` in the remote shell.
4. Observe that LS_COLORS does not match the value in the local shell.

### Expected behaviour

LS_COLORS should not be set if it is set already.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Local machine
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/kmj38cwzv8d1lrfwvcamspq5rqldkf2i-source`

Remote machine
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260206.ae67888`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/kmj38cwzv8d1lrfwvcamspq5rqldkf2i-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491002
