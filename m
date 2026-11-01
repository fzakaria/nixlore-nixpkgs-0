From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onion-lang: init at 0.2.7
Date: Sun, 01 Nov 2026 22:08:25 +0000
Message-ID: <431664.r5730441453@nixpkgs.nixlore.dev>
In-Reply-To: <431664@nixpkgs.nixlore.dev>
References: <431664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431664#pullrequestreview-5730441453
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

One minor change requested below.

When I tried to build this and run the [hello world program](https://github.com/sjrsjz/onion-lang#hello-world), I get an error. I don't understand the language to know what's expected here, but I'd have hoped the simplest demo in the upstream README would work!
```console
$ cat hello.onion 
@required 'stdlib';

main := () -> {
    stdlib.io.println("Hello, Onion World!");
};

main();

$ ./result/bin/onion run hello.onion 
Error: Compilation failed: Semantic Error: Undefined variable 'stdlib'
 --> 4:5
     |
4    |     stdlib.io.println("Hello, Onion World!");
     |     ~~~~~~

Help: Ensure the variable is defined in the current scope before use.
AST analysis failed
```
Finally, a very trivial nit: your commit is showing up as having separate author and committer because it looks like you've changed your email address between the first time you created this commit and your most recent rebase/cherry-pick/amendment. Can you fix it with `GIT_COMMITTER_EMAIL=<value> git commit --amend` and/or `GIT_AUTHOR_EMAIL=<value> git commit --amend --reset-author`?  You can check things match with `git log -1 --format=full`.

## Checklists

New package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

- [x] File paths match [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation)
- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Source is a [trusted mirror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix), official source or upstream-trusted source
- [x] Source uses an appropriate fetcher
- [ ] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [ ] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
        - *See inline comment*
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Non-trivial packaging decisions documented
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb)
- [ ] Executables verified
    - *See commentary*

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · d357a2b54f0b6dc4aeb4e993190a52cf151b6f24 → 1347a4fcffb0553dde3bef8bc10b10942a30216c

Expand this for a reproducible command.
```sh
npb --base d357a2b54f0b6dc4aeb4e993190a52cf151b6f24 --head 1347a4fcffb0553dde3bef8bc10b10942a30216c -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `onion-lang`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
