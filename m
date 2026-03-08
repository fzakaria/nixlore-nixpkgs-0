From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv: cannot build any two haskellPackages
Date: Sun, 08 Mar 2026 21:05:14 +0000
Message-ID: <498023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498023
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

While attempting to build a `home-manager` profile which contains any two of `haskellPackages` I get the following:

```sh
error: Cannot build '/nix/store/9qp9cj9sdjb038wh3pz304myg9waa66p-home-manager-path.drv'.
       Reason: builder failed with exit code 255.
       Output paths:
         /nix/store/8y1qbypm3lar6bqwi99zcpm0jdiba94x-home-manager-path
       Last 5 log lines:
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/36dbbxxbkmmxkjp118wi571iy4r65k65-haskell-language-server-2.13.0.0/lib/links/libHSasync-2.2.6-4U3pQCUh6GtD1Fk5LMtzNq-ghc9.10.3.dylib' and
       >   `/nix/store/8nbf776b699v1rfdwhm88j361cd61wpp-cabal-install-3.16.1.0/lib/links/libHSasync-2.2.6-4U3pQCUh6GtD1Fk5LMtzNq-ghc9.10.3.dylib'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
       For full logs, run:
         nix log /nix/store/9qp9cj9sdjb038wh3pz304myg9waa66p-home-manager-path.drv
```

These are all the logs, meaning running `nix log /nix/store/9qp9cj9sdjb038wh3pz304myg9waa66p-home-manager-path.drv` does not provide any more info.

Trying with some other combination also fails, like having `cabal-install` and `cabal-add`, `cabal-install` and `hoogle` and so on.

I haven't opened this on the `home-manager` repo because I assume this is on `nixpkgs` side ( `pkgs.buildEnv`), but I've had this issue for some days already and I'm wondering why this hasn't happened to anyone else.

### Steps to reproduce

Check out this PR (https://github.com/DavSanchez/nix-dotfiles/pull/233) for my dot files and perform something like `home-manager build --flake .#david@solio` on an `aarch64-darwin` machine.

### Expected behaviour

Should build without issues

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/az8lhj92ggbhkvkssl3ahf4c9d387h2g-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498023
