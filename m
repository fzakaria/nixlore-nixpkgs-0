From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc: cannot satisfy -package-id base-4.19.2.0-32b8
Date: Tue, 26 Aug 2025 15:15:36 +0000
Message-ID: <437144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437144
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I created a Nix shell with `ghc` and tried to run a Haskell program. `runghc` can't find the Haskell base package. This occurs whether I use `nix-shell` or `nix shell`.

### Steps to reproduce
```
$ cat Main.hs
main :: IO ()
main = do
  putStrLn "Hello from Haskell!"

$ nix-shell -p ghc

$ runghc Main.hs
<command line>: cannot satisfy -package-id base-4.19.2.0-32b8
    (use -v for more information)

$ exit
exit

$ nix shell nixpkgs#ghc

$ runghc Main.hs
<command line>: cannot satisfy -package-id base-4.19.2.0-32b8
    (use -v for more information)
```
### Expected behaviour

I expect the Haskell program to run and print a message.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11pre851350.3b9f00d7a7bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8ifwm76dxdr5g0lqw598x6hffpsqa601-nixos/nixos`
```
### Notify maintainers

@guibou @cdepillabout @maralorn @sternenseemann @wolfgangwalther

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437144
