From: "chasinglogic" <chasinglogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gemini-cli: collides with nodePackages.prettier
Date: Tue, 09 Sep 2025 06:50:37 +0000
Message-ID: <441394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441394
X-GitHub-Login: chasinglogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

You cannot install both gemini-cli and prettier as they cause a nix store collision. Using my home-manager flake I get this result:

```
error: Cannot build '/nix/store/ngmgkvls1bfd18ahz9fq0d75k2jrmmrm-home-manager-path.drv'.
       Reason: builder failed with exit code 25.
       Output paths:
         /nix/store/whfflid8k92vya7vdq038rs7synkgw8n-home-manager-path
       Last 1 log lines:
       > error: collision between `/nix/store/zaq0b32xbp3bw8ld0i8rnnyccn6c7ks0-prettier-3.5.3/lib/node_modules/prettier/package.json' and `/nix/store/6cly52bn1x87hzcgm26dfnj5k7xgxsay-gemini-cli-0.1.5/lib/node_modules/prettier/package.json'
       For full logs, run:
         nix-store -l /nix/store/ngmgkvls1bfd18ahz9fq0d75k2jrmmrm-home-manager-path.drv
error: Cannot build '/nix/store/lakdfdzrzn2mi4jsxjgi19451l26y2a7-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kxfhk0hkr8xmvcj16vwlpb52fp6a7yii-home-manager-generation
```

### Steps to reproduce

1. Create a home-manager `home.nix` that includes both `gemini-cli` and `nodePackages.prettier` in `home.packages` 
2. Run `home-manager switch`
3. Observe the failure

I presume this would also happen if you tried to install them via `configuration.nix` but haven't tested yet.

### Expected behaviour

Both gemini-cli and prettier to be installed

### Screenshots

_No response_

### Relevant log output

```console
error: collision between `/nix/store/zaq0b32xbp3bw8ld0i8rnnyccn6c7ks0-prettier-3.5.3/lib/node_modules/prettier/package.json' and `/nix/store/6cly52bn1x87hzcgm26dfnj5k7xgxsay-gemini-cli-0.1.5/lib/node_modules/prettier/package.json'
```

### Additional context

_No response_

### System metadata

these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/rkkijn4d77j3jakl12kmqdrq1qrja9yn-DarwinTools-1
  /nix/store/c02h3n6p68qik58srhlzpdw11rk7qv1a-nix-info
copying path '/nix/store/rkkijn4d77j3jakl12kmqdrq1qrja9yn-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/c02h3n6p68qik58srhlzpdw11rk7qv1a-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/lckibjcn7y1s21f0nwk0ap559c1z2n99-nixpkgs/nixpkgs`

### Notify maintainers

@FlameFlag 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441394
