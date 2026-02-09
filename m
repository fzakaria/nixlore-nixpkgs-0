From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.mdx: bad interaction with logs.lwt
Date: Mon, 09 Feb 2026 12:40:48 +0000
Message-ID: <488715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488715
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi,

When `mdx` is installed, it installs `logs` without `lwt` support and prevents further `logs.lwt` enabling.

### Steps to reproduce

I made a small repro here: https://github.com/redianthus/logs_lwt_nix

```shell-session
$ cd logs_lwt_nix
$ nix-shell --command "dune build ./main.exe"
File "dune", line 4, characters 33-41:
4 |  (libraries cohttp-lwt-unix logs logs.lwt lwt))
                                     ^^^^^^^^
Error: Library "logs.lwt" in
/nix/store/yh7rcd8rhhvkxshja9y6xbkrfmznxi67-ocaml5.3.0-logs-0.10.0/lib/ocaml/5.3.0/site-lib/logs/lwt
is hidden (unsatisfied 'exists_if').
-> required by _build/default/main.exe
```

If one removes the `mdx` line in `shell.nix`, then it works.

### Expected behaviour

I think mdx should not prevent enabling lwt support in logs.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 25.11 (Xantusia), 25.11.3202.30a3c519afcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/2ax5fc7s1w96xkav8kjmp29g9gb1sd1y-nixos-25.11/nixos`

### Notify maintainers

cc @romildo @sternenseemann who are maintainers of mdx/logs
cc @vbgl who might be able to help here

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488715
