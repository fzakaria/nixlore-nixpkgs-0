From: "Fjorge0" <Fjorge0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: rebuild fails when flake modules include path from local non-flake input
Date: Mon, 14 Jul 2025 18:22:28 +0000
Message-ID: <425171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425171
X-GitHub-Login: Fjorge0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have a directory inside `/etc/nixos` with additional `.nix` configuration files which I include as an input to `flake.nix`:
```nix
inputs = {
  configs = {
    url = "path:config";
    flake = false;
  };
  ...
};
```
In my outputs, I put some of those files in my `modules` array:
```nix
outputs = { self, ... } @ inputs: let inherit (self) outputs; in {
  nixosConfigurations.<hostname> = nixpkgs.lib.nixosSystem {
    ...
    modules = [
      ...
      # power management
      "${inputs.configs}/nix/power.nix"
    ];
  };
};
```
When building with the rewrite, I get the error
```
error: path '/nix/store/liyan1l68ikxbjb1xfxdq8hllf2zhsd0-source/nix/power.nix' does not exist
```
and inspecting the store path, it's my `/etc/nixos` instead of `/etc/nixos/config`.
If I edit the path in the `modules` array to `${inputs.configs}/config/nix/power.nix`, I get a similar error
```
error: path '/nix/store/2ngfpqbdcj4drr776ia3m1wyr2p8x305-source/config/nix/power.nix' does not exist
```
except inspecting this path, it's the expected `/etc/nixos/config`.

### Steps to reproduce

1. Make a NixOS configuration with `flake.nix`
2. Create `configs/nix/` in the root of the NixOS configuration
3. Add some `.nix` configuration file to the `configs/nix/`
4. Replicate the config snippets in the description section
5. Enable rebuild-ng with `system.rebuild.enableNg = true;`
6. Run `nixos-rebuild switch --upgrade`

### Expected behaviour

The build completes successfully using the original `nixos-rebuild`. I expect the rewrite to work the same, and I haven't been able to find anything saying otherwise for this issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250713.650e572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zxsyclzkhw7csmjb59h245nvmlp7gk1k-source`

### Notify maintainers
@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425171
