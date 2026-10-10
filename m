From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gh-stack (installSkill error with Go modules)
Date: Sat, 10 Oct 2026 00:53:40 +0000
Message-ID: <572301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572301
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```sh
nix-build -E 'with import ./. {}; gh-stack.overrideAttrs (o: { vendorHash = lib.fakeHash; })' \
  -A goModules --no-out-link
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: installPhase
ERROR: installSkill: error: no skillBase given and $pname is unset
```

### Additional context

The bug was uncovered in #571486.

It applies to any Go package that enables the [`installAgentSkills` hook](https://github.com/NixOS/nixpkgs/tree/6d6bb4bda01debdcf02e16fb571a212e405426d7/pkgs/by-name/in/installAgentSkills), because the [`goModules` derivation](https://github.com/NixOS/nixpkgs/blob/19c766f93edc5352f6f3587929c1c8051ee97647/pkgs/build-support/go/module.nix) inherits the hook but does not have a `pname`.

It is reproducible on `master` @ bd6cd3b28a7f7481b2f9e7cee43e1a620b0040c0, but Hydra does not fail on the current package because `ghp0agjm594lknhkaq2igqgk8l12bxzr-gh-stack-0.1.1-go-modules.drv` gets substituted:

```console
$ nix-store --realise /nix/store/ghp0agjm594lknhkaq2igqgk8l12bxzr-gh-stack-0.1.1-go-modules.drv
/nix/store/yikab2ydsikf3gkzg6y6xgg0c2b4nbc5-gh-stack-0.1.1-go-modules
```
```console
$ nix path-info /nix/store/yikab2ydsikf3gkzg6y6xgg0c2b4nbc5-gh-stack-0.1.1-go-modules --json --json-format 2
{
  "info": {
    "yikab2ydsikf3gkzg6y6xgg0c2b4nbc5-gh-stack-0.1.1-go-modules": {
...
      "signatures": [
        "cache.nixos.org-1:lqOAl4A/Ahv877iANVgu8zcBKyG4f1mz3Enqm5FmuhJzRIJ/riuQNReDxCm2qxONroF8zFLH+hLVHRXPHRdVBw=="
      ],
...
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.05 (Yarara), 26.05.20261006.b253099`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.23.1) 2.35.2`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers

@ethancedwards8 @Mic92 (based on the Git history of `installAgentSkills`) 

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572301
