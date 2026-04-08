From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Caddy with caddy-dns/cloudflare v0.2.4
Date: Wed, 08 Apr 2026 08:10:20 +0000
Message-ID: <507811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507811
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to build the cloudflare plugin in version 0.2.4

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nix log /nix/store/0hz6k9y63sg1lwi2jqr5shjiqilqq8pd-caddy-src-with-plugins-95f584b0cdec3d71d416e3e9994abff9-2.11.2.drv
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Error: accepts at most 1 arg(s), received 8
accepts at most 1 arg(s), received 8
```

### Additional context

Well, I'm unsure if this issue is in the plugin itself. I can't find any open [issue](https://github.com/caddy-dns/cloudflare/issues) to this error, so I try it first here.

This is my config that I tried:
```nix
services.caddy = {
    enable = true
    extraConfig = "...";
    environmentFile = "${config.age.secrets.caddy-env-file.path}";
    package = pkgs.caddy.withPlugins {
      plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
      hash = "";
    };
};
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4-2-pve, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source`

### Notify maintainers

@stepbrobd @techknowlogick @ryan4yin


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
GitHub: https://github.com/NixOS/nixpkgs/issues/507811
