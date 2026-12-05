From: "huaxel" <huaxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trufflehog: wrapper rejects callers that pass --no-update
Date: Sat, 05 Dec 2026 12:09:26 +0000
Message-ID: <597907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597907
X-GitHub-Login: huaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

The Nixpkgs wrapper for TruffleHog 3.100.1 prepends --no-update. If accaller also passes --no-update, TruffleHog receives the flag twice and exits before scanning with flag 'no-update' cannot be repeated. The underlying binary succeeds with the exact same arguments. This affects funes 1.14.0, which passes the flag explicitly, but funes is not needed to reproduce the bug.

### Steps to reproduce

 1. Start a shell with TruffleHog from the affected Nixpkgs revision:
```sh
nix shell github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd#trufflehog
```
 2. Create and scan a benign file with --no-update:
```sh
d=$(mktemp -d)
printf 'benign fixture\n' > "$d/input.txt"
trufflehog filesystem "$d/input.txt" --no-verification --no-update
```
3. Observe that TruffleHog exits with code 1 before scanning and prints flag 'no update' cannot be repeated.

4. Run the same command without the explicit flag:
```sh
trufflehog filesystem "$d/input.txt" --no-verification
```
The scan succeeds. Self-updates are still disabled because the Nixpkgs wrapper supplies --no-update.

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
  outputs =
   { nixpkgs, ... }:
   let
     system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
   in
   {
    packages.${system}.default = pkgs.trufflehog;
   };
}
```

### Expected behaviour

The scan runs with self-updates disabled, even when the caller explicitly supplies --no-update.

### Screenshots

_No response_

### Relevant log output

```console
trufflehog: error: flag 'no-update' cannot be repeated, try --help
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.3.7-2-cachyos, CachyOS Linux, noversion, rolling`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.36.0`
- nixpkgs: `/nix/store/xbg8k5ldzgy3g8jkbi06rarzjw6wiqxp-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/597907
