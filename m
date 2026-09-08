From: "skoove" <skoove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helix: grammarsOverlay contains things that when overwritten causes build faliures
Date: Tue, 08 Sep 2026 01:09:52 +0000
Message-ID: <561113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561113
X-GitHub-Login: skoove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `grammarsOverlay` argument has default values that when overwritten, cause build failures. This means that if you want to add in an extra grammar, you need to go and copy paste the default argument, as I am not aware of any way to merge the default argument and something else.

### Steps to reproduce

1. Override `grammarsOverlay`
2. Attempt to build
3. cry

```nix
pkgs.helix.override {grammarsOverlay = lib.defaultMerge (final: prev: {
      tree-sitter-nbcl = pkgs.tree-sitter.buildGrammar {
        language = "nbcl";
        version = "44ffed41c120116e38a3e2d133ffdb24a493aa4a";
        src = pkgs.fetchGit {
          url = "https://github.com/NBCL-Lang/tree-sitter-nbcl";
          rev = "44ffed41c120116e38a3e2d133ffdb24a493aa4a";
          hash = "";
        };
      };
    });}
```

### Expected behaviour

It would be much better (in my likely flawed opinion) if this stuff was merged with the option inside the module rather than being a default argument, so that the things it fixes are still there, but are not overwritten from trying to actually use the packages options

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/8q0fc9555jflm66djixxfr7gh55pl20p-tree-sitter-agda-c21c3a0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/kk5bd0s00s7bbw0bw4d533fw2nwg35cf-tree-sitter-agda-c21c3a0
       Last 6 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2y606q0ilf53blmd04lhx3sy3x4fmrq4-source
       > source root is source
       > Running phase: patchPhase
       > rm: cannot remove 'tree-sitter.json': No such file or directory
       For full logs, run:
         nix log /nix/store/8q0fc9555jflm66djixxfr7gh55pl20p-tree-sitter-agda-c21c3a0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.49, NixOS, 26.11 (Zokor), 26.11.20260905.c043004`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/igrbwnqkyn9z88d3kvwhgfrwh6firl0w-source`

### Notify maintainers

@danth
@aciceri 
@90-008 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561113
