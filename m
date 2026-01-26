From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Mon, 26 Jan 2026 13:21:25 +0000
Message-ID: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I have a [custom package](https://github.com/diogotcorreia/dotfiles/blob/7766271a6fe7df93c1f44e146149971ef1a05ee6/packages/book-metadata-api.nix) that uses pnpm. When building locally (Nix 2.31.2), everything works fine.
However, when building on GitHub Actions, the hash for `pnpmDeps` frequently has a mismatch with the expected one. Sometimes retrying the run fixes the problem, but not always. Interestingly, the hash it gets is not always the same:

https://github.com/diogotcorreia/dotfiles/actions/runs/21357465859/job/61469393488?pr=111
```
error: hash mismatch in fixed-output derivation '/nix/store/q745430xvhjpy9y4bbs2p7p8w0nhy61j-book-metadata-api-pnpm-deps.drv':
         specified: sha256-isco9zsgbzfG+nHvEXNiGoRaDxeRhIYzmrNsrw9oyec=
            got:    sha256-1OeZzKfzzzabCXI2nsKp1SRFz4rzEFuDb6y6vP4r6O4=
```

https://github.com/diogotcorreia/dotfiles/actions/runs/21357465859/job/61470625836?pr=111
```
error: hash mismatch in fixed-output derivation '/nix/store/q745430xvhjpy9y4bbs2p7p8w0nhy61j-book-metadata-api-pnpm-deps.drv':
         specified: sha256-isco9zsgbzfG+nHvEXNiGoRaDxeRhIYzmrNsrw9oyec=
            got:    sha256-wXLu8I50lYzJKvnZn/fS+5+prVUYDszTvBGBwPAXRUw=
```

Both of these runs appear to be using Nix 2.33.0.
These actions are run against commit https://github.com/diogotcorreia/dotfiles/pull/111/commits/7766271a6fe7df93c1f44e146149971ef1a05ee6

---

Note: It also doesn't appear to be isolated to that specific package. While packaging [discord-nordic](https://github.com/orblazer/discord-nordic), the same thing has happened:

https://github.com/diogotcorreia/dotfiles/actions/runs/21335933059/job/61407831799 (commit https://github.com/diogotcorreia/dotfiles/commit/e0c05f5ef260117d0804391d412861133a7d827c)
```
error: hash mismatch in fixed-output derivation '/nix/store/z4wdabmbncnkmrw1i0rgfdcf1ryg7zw4-discord-nordic-pnpm-deps.drv':
         specified: sha256-oCdJNX/bft8OFNw+KbizfsDgY03iTcISEjqshJNcZWQ=
            got:    sha256-RAHLq+MhvTbofoPqWGBOAM/vhk1+7zlfldo42Spzi/k=
```

Re-running the build again succeeded.

### Steps to reproduce

I'm not sure how exactly to reproduce this, since it doesn't appear to happen on my machine.
My dotfiles contain a flake, so that part should be easy to reproduce, by running `nix build .#book-metadata-api.pnpmDeps -L`.

I'll update this section if I find anything else.

### Expected behaviour

The hash should always match

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'll be happy to help with debugging, just let me know what you need from my side.

Relates to: https://github.com/NixOS/nixpkgs/pull/469950

### System metadata

Unfortunately can't run this on GitHub Actions

### Notify maintainers

@Scrumplex @gepbird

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484013
