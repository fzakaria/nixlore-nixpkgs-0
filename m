From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: fails to launch
Date: Sat, 23 May 2026 17:50:46 +0000
Message-ID: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Steam cannot launch anymore

`bwrap: setuid use of bubblewrap is not supported in this build`

### Steps to reproduce

1. Relevant configuration (some of those might not be the relevant, but I included them for possible debugging side effects) :
  ```nix
   { pkgs, ... }:
   {
     programs = {
       steam = {
         enable = true;
         gamescopeSession.enable = true;
         protontricks.enable = true;
         extest.enable = true;
         remotePlay.openFirewall = true;
         localNetworkGameTransfers.openFirewall = true;
       };
   
       gamescope = {
         enable = true;
         capSysNice = true;
       };
   
       gamemode.enable = true;
     };
   
     environment.systemPackages = with pkgs; [
       gamescope-wsi
     ];
   }
   ```
2. `nixos-rebuild boot`
3. login
4. `steam`
5. Observe error output: `bwrap: setuid use of bubblewrap is not supported in this build`

### Expected behaviour

A working steam program

### Screenshots

_No response_

### Relevant log output

```console
`bwrap: setuid use of bubblewrap is not supported in this build`
```

### Additional context

Happened after NixOS version `26.05.20260515.d233902` (this version's steam works)

In-between versions _might_ exist, in which case a bisecting might be interesting for debugging purposes

### System metadata

- **system**: `"x86_64-linux"`
- **host os**: `Linux 7.0.9-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260521.f83fc3c`
- **multi-user?**: `yes`
- **sandbox**: `yes`
- **version**: `nix-env (Determinate Nix 3.21.0) 2.34.6`
- **channels(root)**: `""`
- **nixpkgs**: `/nix/store/iw55pnay8wlmm8m2l3svz2rbv3w6vzzs-source`

### Notify maintainers

@Atemu @K900 @mkg20001

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523427
