From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpv-cheatsheet
Date: Tue, 24 Feb 2026 20:09:45 +0000
Message-ID: <493770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493770
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```nix
programs.mpv = {
  enable = true;
  scripts = with pkgs.mpvScripts; [
    mpv-cheatsheet
  ];
};
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

For me the hydra site is not loading

### Relevant log output

```console
error: Cannot build '/nix/store/lx4y68rwll3i987zc7a2gqrrf8nnfxif-browserify-17.0.1.drv'.
       Reason: builder failed with exit code 127.
       Output paths:
         /nix/store/bijkcbvgclvvyjy26iaj8dd48xwkk4wq-browserify-17.0.1
       Last 25 log lines:
       > Adding metadata fields to: node_modules/stream-browserify/package.json
       > Adding metadata fields to: node_modules/stream-browserify/node_modules/readable-stream/package.json
       > Adding metadata fields to: node_modules/stream-combiner2/package.json
       > Adding metadata fields to: node_modules/stream-http/package.json
       > Adding metadata fields to: node_modules/stream-http/node_modules/readable-stream/package.json
       > Adding metadata fields to: node_modules/stream-splicer/package.json
       > Adding metadata fields to: node_modules/string_decoder/package.json
       > Adding metadata fields to: node_modules/subarg/package.json
       > Adding metadata fields to: node_modules/supports-preserve-symlinks-flag/package.json
       > Adding metadata fields to: node_modules/syntax-error/package.json
       > Adding metadata fields to: node_modules/through/package.json
       > Adding metadata fields to: node_modules/through2/package.json
       > Adding metadata fields to: node_modules/timers-browserify/package.json
       > Adding metadata fields to: node_modules/tty-browserify/package.json
       > Adding metadata fields to: node_modules/typedarray/package.json
       > Adding metadata fields to: node_modules/umd/package.json
       > Adding metadata fields to: node_modules/undeclared-identifiers/package.json
       > Adding metadata fields to: node_modules/url/package.json
       > Adding metadata fields to: node_modules/util/package.json
       > Adding metadata fields to: node_modules/util-deprecate/package.json
       > Adding metadata fields to: node_modules/vm-browserify/package.json
       > Adding metadata fields to: node_modules/which-typed-array/package.json
       > Adding metadata fields to: node_modules/wrappy/package.json
       > Adding metadata fields to: node_modules/xtend/package.json
       > /nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux/setup: line 1811: npm: command not found
       For full logs, run:
         nix log /nix/store/lx4y68rwll3i987zc7a2gqrrf8nnfxif-browserify-17.0.1.drv
error: Cannot build '/nix/store/766bd19vj4hl3d296mv2vgnjnkw6s9qa-mpv-cheatsheet-0.30.0.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h33ncqn0rxdzklcy79yfd0qb4pcxilav-mpv-cheatsheet-0.30.0.2
error: Cannot build '/nix/store/lnwq5wikprqr61ql8qknfwq2dfypz7ig-mpv-with-scripts-0.41.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/il779ydp43i7h889z3wdjj0kzvwam4v4-mpv-with-scripts-0.41.0
error: Cannot build '/nix/store/dlyy8ivqnmm4nqmpxf7db4kwmccrky50-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/apvyg7addak1d2dq9zn4c4vjc7gkk9mz-home-manager-path
error: Cannot build '/nix/store/dr9h0rwfq7qc3569k2897nr4vawllxw4-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hd4hs95hhxarr7m7ngdbj3qzmmy83kcj-home-manager-generation
error: Cannot build '/nix/store/m3vn1bg70via16n0rafdv1p59xr7hypg-unit-home-manager-artem.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hmsgli51cjk1bxcjs7qml3gd0fmi5cal-unit-home-manager-artem.service
error: Cannot build '/nix/store/g86d44kcjwj7f38a783d8svb79nj2xgj-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mv2jpfslhqvnjnwk1xqd13pzmgi85xn4-system-units
error: Cannot build '/nix/store/abwgbp7zjf1kwjx0p502pg3qh4kzbgzp-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d6slcqv9pcv796chxnhcql7dbr89h1xd-etc
error: Cannot build '/nix/store/30v1dq8f9bg3hny1sq4hba5idpz1cwc8-nixos-system-homePC-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w7f2bjchd8snrq8sfbahgfgirmqaclxb-nixos-system-homePC-26.05.20260223.2fc6539
```

### Additional context

The real error is in browserify, but it has no maintainers.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@ambroisie 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493770
