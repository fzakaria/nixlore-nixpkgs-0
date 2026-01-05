From: "jitzerttok51" <jitzerttok51@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bytestring-nums: nix bundle fails: bytestring-nums is broken (GHC 9.x ambiguity error)
Date: Mon, 05 Jan 2026 12:14:43 +0000
Message-ID: <477128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477128
X-GitHub-Login: jitzerttok51
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The built-in `nix bundle` command fails to evaluate because one of its internal dependencies (`arx` via `bytestring-nums`) is marked as broken. When forced with `NIXPKGS_ALLOW_BROKEN=1`, the build fails due to a Haskell compilation error regarding ambiguous occurrences of `foldl'`.

### Steps to reproduce

1. Run `nix bundle .#your-package` (on any flake-enabled system using a recent nixpkgs unstable).
2. Observe the "marked as broken" error.
3. Run `NIXPKGS_ALLOW_BROKEN=1 nix bundle .#your-package --impure`.
4. Observe the GHC compilation failure in `bytestring-nums-0.3.6`.

### Expected behaviour

Create a nix self contained bundle executable

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/ifv95nlys5mdqr3mf0hw9gfnrmnxxfh2-bytestring-nums-0.3.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c6spmzbhqfsqlp6cq1lh0jy9rdczl4xy-bytestring-nums-0.3.6-doc
         /nix/store/n3075104gw28i6m3v8fgmcvzmrykib17-bytestring-nums-0.3.6
       Last 25 log lines:
       >
       > Data/ByteString/Nums/Careless/Int.hs:112:33: error: [GHC-87543]
       >     Ambiguous occurrence ‘foldl'’.
       >     It could refer to
       >        either ‘Prelude.foldl'’,
       >               imported from ‘Prelude’ at Data/ByteString/Nums/Careless/Int.hs:12:1-40
       >               (and originally defined in ‘ghc-internal-9.1003.0:GHC.Internal.Data.Foldable’),
       >            or ‘Data.ByteString.foldl'’,
       >               imported from ‘Data.ByteString’ at Data/ByteString/Nums/Careless/Int.hs:15:1-42.
       >     |
       > 112 |   | head bytes == '+'        =  foldl' positive 0 (tail bytes)
       >     |                                 ^^^^^^
       >
       > Data/ByteString/Nums/Careless/Int.hs:113:33: error: [GHC-87543]
       >     Ambiguous occurrence ‘foldl'’.
       >     It could refer to
       >        either ‘Prelude.foldl'’,
       >               imported from ‘Prelude’ at Data/ByteString/Nums/Careless/Int.hs:12:1-40
       >               (and originally defined in ‘ghc-internal-9.1003.0:GHC.Internal.Data.Foldable’),
       >            or ‘Data.ByteString.foldl'’,
       >               imported from ‘Data.ByteString’ at Data/ByteString/Nums/Careless/Int.hs:15:1-42.
       >     |
       > 113 |   | otherwise                =  foldl' positive 0 bytes
       >     |                                 ^^^^^^
       >
       For full logs, run:
         nix log /nix/store/ifv95nlys5mdqr3mf0hw9gfnrmnxxfh2-bytestring-nums-0.3.6.drv
error: Cannot build '/nix/store/y2kf10knb8dlhnh9ky0i8khr8s9vqwjh-arx-0.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/30bj7pmwdxx3rdv0l3d7vazjvii94b1v-arx-0.3.2
         /nix/store/ya50j3kq5nbx8b43s1f2n2wysxdxc75j-arx-0.3.2-doc
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477128
