From: "lobster-mane" <lobster-mane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dux-greeter: mango unsupported after rename
Date: Wed, 04 Nov 2026 01:37:27 +0000
Message-ID: <582949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582949
X-GitHub-Login: lobster-mane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

dux-greeter module throws an error when mango is selected as compositor. mango was formerly called mangowc, but has been renamed. Choosing "mangowc" as compositor option results in: `Failed assertions:
       - Dux Greeter: The compositor "mangowc" is not enabled.`

### Steps to reproduce

My configuration (simplified):

  programs.mango.enable = true;

  services.displayManager.dms-greeter = {
      enable = true;
      compositor = {
          name = "mango";
      };
  };

### Expected behaviour

dux-greeter module should accept `mango` as valid input for the compositor option instead of `mangowc`

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at «github:nixos/nixpkgs/0bb2eedc20e4739f29e8045034f2828ad7054f8f?narHash=sha256-fiPJ88izTVucjeo2EQ3jk4aWmLg03I1D4vxnX2QjEgE%3D»/lib/attrsets.nix:1711:13:
         1710|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1711|             head values
             |             ^
         1712|           else

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/0bb2eedc20e4739f29e8045034f2828ad7054f8f?narHash=sha256-fiPJ88izTVucjeo2EQ3jk4aWmLg03I1D4vxnX2QjEgE%3D»/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `services.displayManager.dux-greeter.compositor.name':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `services.displayManager.dux-greeter.compositor.name' is not of type `one of "niri", "hyprland", "sway", "mangowc", "miracle-wm", "labwc"'. Definition values:
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0-cachyos, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@LuckShiba 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/582949
