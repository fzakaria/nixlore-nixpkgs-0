From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cups-pdf: funny module system eval error
Date: Sat, 30 Aug 2025 01:21:53 +0000
Message-ID: <438459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438459
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

:)

### Steps to reproduce

Run `nixos-rebuild dry-build --flake .#test` on the following `flake.nix` in an empty directory.

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { modulesPath, ... }:
            {
              imports = [ "${modulesPath}/profiles/minimal.nix" ];

              boot.loader.grub.enable = false;
              fileSystems."/".device = "nodev";
              nixpkgs = {
                hostPlatform = "x86_64-linux";
              };
              system.stateVersion = "24.05";

              users = {
                mutableUsers = false;
                users.test = {
                  password = "meow";
                  isNormalUser = true;
                  group = "wheel";
                  createHome = true;
                };
              };

              # custom config here
              services.printing.cups-pdf = {
                enable = true;
                instances.pdf = {
                  settings = {
                    Out = "\${HOME}/cups-pdf";
                    UserUMask = "0033";
                  };
                };
              };
            }
          )
        ];
      };
    };
}
```

### Expected behaviour

:)

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/4958qgda8h4lb0vbbmxq8lrzq781zpv4-source/lib/attrsets.nix:1544:13:
         1543|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1544|             head values
             |             ^
         1545|           else

       … while evaluating the attribute 'value'
         at /nix/store/4958qgda8h4lb0vbbmxq8lrzq781zpv4-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: evaluation aborted with the following error message: '(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.'
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/tmp/tmp.8Oc4djGJTs#nixosConfigurations."test".config.system.build.toplevel' --dry-run' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

fails on nixpkgs `master` (e50b14b3557037e5b4132db568b309c933d2fa3c)
also fails on `nixos-unstable` (dfb2f12e899db4876308eba6d93455ab7da304cd)

I don't really want to bisect it but known good revision is 3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5

### Notify maintainers

I don't know the right person to tag here.

@hsjobeki since you wrote the error and are most familiar with it
@Yarny0 since you wrote the cups-pdf module and no one has actually touched it since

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438459
