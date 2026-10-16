From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Fri, 16 Oct 2026 11:00:05 +0000
Message-ID: <574509.c6214032650@nixpkgs.nixlore.dev>
In-Reply-To: <574509@nixpkgs.nixlore.dev>
References: <574509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509#issuecomment-6214032650
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix flake metadata --refresh \
  'github:NixOS/nixpkgs?ref=pull/574509/head'
Resolved URL:  github:NixOS/nixpkgs/pull%2F574509%2Fhead
Locked URL:    github:NixOS/nixpkgs/1304fdf1d8bf1bb41681b4d7e7a049ffb70f8bc3
Description:   A collection of packages for the Nix package manager
Revision:      1304fdf1d8bf1bb41681b4d7e7a049ffb70f8bc3
Last modified: 2026-10-16 11:41:22
$
$ nix run --impure --print-build-logs --refresh 'github:NixOS/nixpkgs?ref=pull/574509/head#atuin' -- --version
atuin 18.23.0 (NO_GIT)
```

```console
$ revision="$(
  nix flake metadata --refresh --json \
    'github:NixOS/nixpkgs?ref=pull/574509/head' |
    jq --raw-output --exit-status '.locked.rev'
)" &&
printf 'Nixpkgs revision: %s\n' "$revision" &&
nix run --impure --print-build-logs \
  "github:NixOS/nixpkgs/${revision}#atuin" -- --version
Nixpkgs revision: 1304fdf1d8bf1bb41681b4d7e7a049ffb70f8bc3
atuin 18.23.0 (NO_GIT)
```

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.5) 2.34.8`
 - nixpkgs: `/nix/store/pgp7knjgswsdv1mzgdhx21v8zmdkbisy-source`
```
