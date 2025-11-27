From: "liveifsh" <liveifsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: devenv: Shell fails to build after devenv init
Date: Thu, 27 Nov 2025 21:52:11 +0000
Message-ID: <465749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465749
X-GitHub-Login: liveifsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

I wanted to create a new project and ran devenv init inside an empty directory. It failed to build with error
```
error: The option `env.PC_CONFIG_FILES' was accessed but has no value defined. Try setting the option.
```
And a huge stacktrace above it

I tried to look up this var in devenv wiki but no matches were found

### Steps to reproduce

Create an empty directory and call ```devenv init``` inside

### Expected behaviour

Devenv creates a sample environment, builds it and enters the devshell without any errors

### Screenshots

https://github.com/user-attachments/assets/a91d19d6-b56c-4444-96a4-5a692614c0a2

https://github.com/user-attachments/assets/584992e9-2327-40f4-a077-26805ab8a9fd

https://github.com/user-attachments/assets/37ec0754-c850-48a8-9963-62caa9f91303

### Relevant log output
```console
❯ devenv init
Creating devenv.nix
Creating devenv.yaml
Creating .envrc
Creating .gitignore
direnv: loading ~/Dev/devenvtest/.envrc
direnv: using devenv
warning: creating lock file "/home/livefish/Dev/devenvtest/devenv.lock":
• Added input 'devenv':
    'github:cachix/devenv/efdb20acc0d7fd8334055abfd6e841163457be9d?dir=src/modules' (2025-11-27)
• Added input 'git-hooks':
    'github:cachix/git-hooks.nix/50b9238891e388c9fdc6a5c49e49c42533a1b5ce' (2025-11-24)
• Added input 'git-hooks/flake-compat':
    'github:edolstra/flake-compat/f387cd2afec9419c8ee37694406ca490c3f34ee5' (2025-10-27)
• Added input 'git-hooks/gitignore':
    'github:hercules-ci/gitignore.nix/cb5e3fdca1de58ccbc3ef53de65bd372b48f567c' (2025-11-10)
• Added input 'git-hooks/gitignore/nixpkgs':
    follows 'git-hooks/nixpkgs'
• Added input 'git-hooks/nixpkgs':
    follows 'nixpkgs'
• Added input 'nixpkgs':
    'github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff' (2025-10-24)
• Added input 'pre-commit-hooks':
    follows 'git-hooks'
⠼ Building shell                                                                                                                                                                                                direnv: ([/nix/store/wpj4la1jgf0p8aimfzx49gfr3228vk8f-direnv-2.37.1/bin/direnv export fish]) is taking a while to execute. Use CTRL-C to give up.
• Using Cachix caches: devenv
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'devenv-shell'
         whose name attribute is located at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'PC_CONFIG_FILES' of derivation 'devenv-shell'

       … while calling anonymous lambda
         at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/lib/attrsets.nix:1691:14:
         1690|         zipAttrsWith (
         1691|           n: values:
             |              ^
         1692|           let

       … while calling the 'head' builtin
         at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while calling anonymous lambda
         at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/lib/types.nix:848:22:
          847|                 value = mapAttrs (
          848|                   n: v:
             |                      ^
          849|                   if lazy then

       … while evaluating the attribute 'optionalValue.value'
         at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/lib/modules.nix:1227:5:
         1226|
         1227|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1228|   };

       … while evaluating the attribute 'emptyValue.value'
         at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/lib/types.nix:254:11:
          253|           merge
          254|           emptyValue
             |           ^
          255|           getSubOptions

       … while evaluating the attribute 'mergedValue'
         at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/lib/modules.nix:1166:5:
         1165|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1166|     mergedValue =
             |     ^
         1167|       if isDefined then

       … while calling the 'throw' builtin
         at «github:cachix/devenv-nixpkgs/d1c30452ebecfc55185ae6d1c983c09da0c274ff»/lib/modules.nix:1185:9:
         1184|         # handling.  If changed here, please change it there too.)
         1185|         throw
             |         ^
         1186|           "The option `${showOption loc}' was accessed but has no value defined. Try setting the option.";

       error:
       error: The option `env.PC_CONFIG_FILES' was accessed but has no value defined. Try setting the option.
✖ Building shell in 6.76s
Error:   × Command `/nix/store/d40zm6dysz01wiz6zhvlwy86pcqvyzms-devenv-nix-2.30.4/bin/nix --show-trace --extra-experimental-features nix-command --extra-experimental-features flakes --option lazy-trees true
  │ --option warn-dirty false --keep-going --max-jobs 6 --option eval-cache false --option always-allow-substitutes true --option http-connections 100 --option extra-substituters https://devenv.cachix.org
  │ --option extra-trusted-public-keys devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw= nixpkgs-python.cachix.org-1:hxjI7pFxTyuTHn2NkvWCrAUcNZLNS3ZAvfYNuYifcEU= print-dev-env --profile /
  │ home/livefish/Dev/devenvtest/.devenv/gc/shell -vv --log-format internal-json` failed with exit code 1

direnv: failed to build the devenv environment. devenv.nix may contain errors. see above.
direnv: export +DEVENV_CMDLINE +DEVENV_DIRENVRC_ROLLING_UPGRADE +DEVENV_DIRENVRC_VERSION
```
### Additional context

I use fish as my shell, but the issue persists if I run bash and do the steps above, so no problem here

I tested it in one of my projects and apparently it doesn't fail if and older version of something is used.

It doesn't fail if I enter an old project and even if I delete .devenv inside it
https://github.com/user-attachments/assets/377736c6-e5d6-4d4b-9a87-287823c4313e

But when I removed devenv.lock (should've saved the contents, sorry) it failed to build with the same error

https://github.com/user-attachments/assets/5afddda3-2893-47b8-917e-c6869ae32d71

So I think the problem was introduced in one of the recent releases

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251122.050e09e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`

### Notify maintainers

@domenkozar
@sandydoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465749
