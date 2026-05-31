From: "smg1024" <smg1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapFirefox: fails for app bundle names with spaces/parentheses
Date: Sun, 31 May 2026 09:39:06 +0000
Message-ID: <526272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526272
X-GitHub-Login: smg1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`wrapFirefox` fails on Darwin when wrapping a Firefox-based browser whose macOS app bundle path contains spaces and parentheses

I hit this while building `zen-beta` from `0xc000022070/zen-browser-flake` on `aarch64-darwin`.

The wrapped app bundle is named: `Zen Browser (Beta).app`

With nixpkgs e9a7635a57597d9754eccebdfc7045e6c8600e6b, the generated build script includes an unquoted path: `touch $out/${libDir}/is-packaged-app`

On Darwin, libDir expands to a path like: `Applications/Zen Browser (Beta).app/Contents/Resources`

The resulting shell command fails because `(Beta)` is parsed as shell syntax rather than as part of a path.

### Steps to reproduce

1. Use nixpkgs `e9a7635a57597d9754eccebdfc7045e6c8600e6b` on `aarch64-darwin`.
2. Build a Darwin package using `wrapFirefox` where `browser.applicationName` contains spaces and parentheses.
3. For example, build `zen-beta 1.20.1b` from `0xc000022070/zen-browser-flake`.
4. Observe that the generated wrapper derivation fails during the build script evaluation.

### Expected behaviour

`wrapFirefox` should quote generated paths so Darwin app bundle names containing spaces, parentheses, or other shell-sensitive characters build correctly.

For example, this generated command:

```sh
touch $out/${libDir}/is-packaged-app
```

should likely be:
```sh
touch "$out/${libDir}/is-packaged-app"
```

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/r72i3sx20b84k72hfy132wwl9n2lhbrc-zen-beta-1.20.1b.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/22sl1smkad7qjpy8xwjxjnw5jhqqkc2c-zen-beta-1.20.1b
       Last 2 log lines:
       > structuredAttrs is enabled
       > /nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: eval: line 1850: syntax error near unexpected token `('
       For full logs, run:
         nix log /nix/store/r72i3sx20b84k72hfy132wwl9n2lhbrc-zen-beta-1.20.1b.drv
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 25.5.0, macOS 26.5`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.34.7+1`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/1jcvn8vajx22lvl0cv6biw10q2cl0pgn-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526272
