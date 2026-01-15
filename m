From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:24:20 +0000
Message-ID: <480141.r3665794621@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#pullrequestreview-3665794621
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look into the rebuids caused by reformatting:

- [extra-container](https://search.nixos.org/packages?channel=unstable&show=extra-container&from=0&size=50&sort=relevance&type=packages&query=extra-container)
- [nix-required-mounts](https://search.nixos.org/packages?channel=unstable&show=nix-required-mounts&from=0&size=50&sort=relevance&type=packages&query=nix-required-mounts)
- [nixos-container](https://search.nixos.org/packages?channel=unstable&show=nixos-container&from=0&size=50&sort=relevance&type=packages&query=nixos-container)
- [nixos-install-tools](https://search.nixos.org/packages?channel=unstable&show=nixos-install-tools&from=0&size=50&sort=relevance&type=packages&query=nixos-install-tools)
- [nixpkgs-manual](https://search.nixos.org/packages?channel=unstable&show=nixpkgs-manual&from=0&size=50&sort=relevance&type=packages&query=nixpkgs-manual)
- [tests.lib-tests](https://search.nixos.org/packages?channel=unstable&show=tests.lib-tests&from=0&size=50&sort=relevance&type=packages&query=tests.lib-tests)
- [tests.nixos-functions.nixos-test](https://search.nixos.org/packages?channel=unstable&show=tests.nixos-functions.nixos-test&from=0&size=50&sort=relevance&type=packages&query=tests.nixos-functions.nixos-test)

Most of these should be self-evident, and boil down to niche/test derivations depending on (parts of) the nixpkgs source tree itself. The manual is another obvious case; we reformat three of its markdown files, because treefmt is configured to run nixfmt on markdown codeblocks. The less obvious cases I commented on inline:
