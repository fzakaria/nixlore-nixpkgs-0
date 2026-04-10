From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: github-runner
Date: Fri, 10 Apr 2026 08:52:36 +0000
Message-ID: <508564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508564
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

On Linux, where the `sandbox`  option is still the default (true), building a machine with github-runner fails.
Here is a flake to reproduce : 
```
{
  description = "Github-runner not building";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    {
      nixosConfigurations = {
        "github-runner" = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            {
              system.stateVersion = "25.11";
              services.github-runners."demo" = {
                enable = true;
                tokenFile = "/run/secrets/not_buiding_anyway";
                url = "https://github.com/nixpkgs";
              };
            }
          ];
        };
      };
    };
}
```

Running `nixos-rebuild build-vm --flake .#github-runner` on it will give : 
```
error: derivation '/nix/store/jh97snhvyhjznhnimlnprykw0b0syhy8-github-runner-2.333.1.drv' has '__noChroot' set, but that's not allowed when 'sandbox' is 'true'
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: derivation '/nix/store/jh97snhvyhjznhnimlnprykw0b0syhy8-github-runner-2.333.1.drv' has '__noChroot' set, but that's not allowed when 'sandbox' is 'true'
```

### Additional context

I think this was introduce by this commit : https://github.com/NixOS/nixpkgs/commit/40231286069a964b48992b00f6293118d91a4aa6 which is nice for darwin users but not so much for linux users I am afraid.

### System metadata

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260225.1267bb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/2fmdx1a2b9hkss7i43az0xfslhkd7hm4-source`
```

### Notify maintainers

@veehaitch  @kfollesdal @aanderse @zimbatm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508564
