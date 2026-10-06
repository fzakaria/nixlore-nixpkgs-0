From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lsfg-vk-2.0.0
Date: Tue, 06 Oct 2026 09:50:15 +0000
Message-ID: <570824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570824
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

use `nixpkgs.url = "nixpkgs/nixos-unstable";`

```nix
nixpkgs = {
  config = {
    allowUnfree = true;
  };
}
```

```nix
environment.systemPackages = with pkgs; [
  faugus-launcher
];
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> Building NixOS configuration
error:
       … while calling the 'head' builtin
         at «https://releases.nixos.org/nixos/unstable/nixos-26.11pre1085777.494ce7fd23ff/nixexprs.tar.zst?narHash=sha256-C9upu7DiyqMGzdnVbapqVYx2QvBXubxyrhSKV3C%2BNgo%3D»/lib/attrsets.nix:1711:13:
         1710|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1711|             head values
             |             ^
         1712|           else

       … while evaluating the attribute 'value'
         at «https://releases.nixos.org/nixos/unstable/nixos-26.11pre1085777.494ce7fd23ff/nixexprs.tar.zst?narHash=sha256-C9upu7DiyqMGzdnVbapqVYx2QvBXubxyrhSKV3C%2BNgo%3D»/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/hdzs6yqq5fr3rramspl0npkprdmz38cq-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/hdzs6yqq5fr3rramspl0npkprdmz38cq-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-artem.serviceConfig':

       … while evaluating definitions from `/nix/store/40h4dglabpdbvbx535xgfz3ifiz49cz6-source/nixos':

       … while evaluating the option `home-manager.users.artem.home.activation.installPackages.data':

       … while evaluating definitions from `/nix/store/40h4dglabpdbvbx535xgfz3ifiz49cz6-source/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'lsfg-vk-2.0.0' in /nix/store/hdzs6yqq5fr3rramspl0npkprdmz38cq-source/pkgs/by-name/ls/lsfg-vk/package.nix:45 because it has an unfree license (‘cc-by-nc-nd-40’)
       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "lsfg-vk"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
┏━ 1 Errors: 
 ⋮ 
┃          1182|         # Apply the 'apply' function to the merged value. This allows optio…
┃ 
┃        … while evaluating the option `system.build.toplevel':
┃ 
┃        … while evaluating definitions from `/nix/store/hdzs6yqq5fr3rramspl0npkprdmz38cq-so…
┃ 
┃        … while evaluating the option `warnings':
┃ 
┃        … while evaluating definitions from `/nix/store/hdzs6yqq5fr3rramspl0npkprdmz38cq-so…
┃ 
┃        … while evaluating the option `systemd.services.home-manager-artem.serviceConfig':
┃ 
┃        … while evaluating definitions from `/nix/store/40h4dglabpdbvbx535xgfz3ifiz49cz6-so…
┃ 
┃        … while evaluating the option `home-manager.users.artem.home.activation.installPack…
┃ 
┃        … while evaluating definitions from `/nix/store/40h4dglabpdbvbx535xgfz3ifiz49cz6-so…
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: Refusing to evaluate package 'lsfg-vk-2.0.0' in /nix/store/hdzs6yqq5fr3rrams…
┃        a) To temporarily allow unfree packages, you can use an environment variable
┃           for a single invocation of the nix tools.
┃ 
┃             $ export NIXPKGS_ALLOW_UNFREE=1
┃ 
┃           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
┃                 then pass `--impure` in order to allow use of environment variables.
┃ 
┃        b) For `nixos-rebuild` you can set
┃          { nixpkgs.config.allowUnfree = true; }
┃        in configuration.nix to override this.
┃ 
┃        Alternatively you can configure a predicate to allow specific packages:
┃          { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
┃              "lsfg-vk"
┃            ];
┃          }
┃ 
┃        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
┃          { allowUnfree = true; }
┃        to ~/.config/nixpkgs/config.nix.
┣━━━                                                             
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 12:16:21 after 29s
Error: 
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:1044
```

### Additional context

For some reason, lsfg-vk-2.0.0, faugus-launcher dependency, ignores allowUnfree = true;

### System metadata

```nix
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261005.494ce7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/hdzs6yqq5fr3rramspl0npkprdmz38cq-source`
```

### Notify maintainers



--- @Gliczy @pabloaul @RoGreat 

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570824
