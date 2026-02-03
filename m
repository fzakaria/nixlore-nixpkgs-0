From: "rmusaev99" <rmusaev99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos-rebuild: Something keeps setting PermitRootLogin to "no" when building image for DO
Date: Tue, 03 Feb 2026 02:02:38 +0000
Message-ID: <486460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486460
X-GitHub-Login: rmusaev99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Here is my openssh config:

`  services.openssh = {
    enable = true;
    ports = [ 22 ];
    
    settings = lib.mkForce {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
      PermitRootLogin = "yes"; 
      UsePAM = false;
      # Add any other settings you want to ensure
      UseDns = false; 
      X11Forwarding = false;
      PrintMotd = false;
    };
  };
`

also:
`  virtualisation.digitalOcean = {
    rebuildFromUserData = false;
    setSshKeys = false;
    setRootPassword = false;
    seedEntropy = false; # optional
  };
`

I build it using nixos-rebuild with target image set to Digital Ocean. All other config options work well but my sshd config for some reason keeps being rewritten and PermitRootLogin set to "no" no matter what.
I spent around 18 hours trying to permit root access to my droplet but it doesn't work no matter what I do. I tried to apply script to my nix config that rewrites it, but didn't help, disabling PAM, tweaking do options didn't either. Please help!

P.S.
I need to allow root access to my machine because apparently NixOps requires root access to the machine, changing targetUser did not help, it still slams into machine as root user no matter what

### Steps to reproduce

Create simple config with settings similar to description (PermitRootLogin is the most important one), build it for Digital Ocean using nixos-rebuild and publish. (Don't forget to create another sudo user aside of root and pass valida ssh public key to connect from your machine). 
Try to connect to it as root - it won't work. 
Then try to connect as another sudo user and check current sshd setup:
`cat /run/current-system/etc/ssh/sshd_config`

### Expected behaviour

PermitRootLogin had to be set to "yes"

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05pre934390.48698d12cc10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/a1i0pxsgny5x2z8wl45i5w019v8s8v2m-nixos-26.05pre934390.48698d12cc10/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486460
