From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lisp-modules: Fetch systems over HTTPS
Date: Tue, 22 Jul 2025 15:50:08 +0000
Message-ID: <427484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427484
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quicklisp [does not support TLS](https://github.com/quicklisp/quicklisp-client/issues/167) and therefore lists release with http in release.txt.

Since nixpkgs uses `fetchzip` we can change the source to be fetched over HTTPS.

Compare

```
# nix eval .#sbcl.pkgs.cacau.src.url
[...]
"https://beta.quicklisp.org/archive/cacau/2020-06-10/cacau-20200610-git.tgz"
```

and

```
$ nix eval nixpkgs#sbcl.pkgs.cacau.src.url
"http://beta.quicklisp.org/archive/cacau/2020-06-10/cacau-20200610-git.tgz"
```

I hope this change makes sense to you @Uthar. 


## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427484
base-commit: a506444d89eb2542aab6066aeab64ffe3fbb1ebc
