From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: Use null for IMAGE_VERSION
Date: Tue, 07 Jul 2026 21:38:11 +0000
Message-ID: <539257.r4649159505@nixpkgs.nixlore.dev>
In-Reply-To: <539257@nixpkgs.nixlore.dev>
References: <539257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539257#pullrequestreview-4649159505
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's worth considering whether (or not) the same logic applies to some of the other version attrs here.

E.g. should

```nix
IMAGE_ID = optionalString (config.system.image.id != null)
```

be
```nix
${if config.system.image.id == null then null else "IMAGE_ID"} =
```

too?

Let's merge this as-is and leave that question as an exercise for future PRs.

---

Thanks for contributing to Nixpkgs! Hopfully the first of many.

If you're ever unsure, you'll find [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) very helpful, as well as the more topical READMEs like `pkgs/README.md`, `doc/README.md`, `nixos/README.md`, etc. There are also various channels like https://matrix.to/#/#dev:nixos.org for asking contribution-related questions.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
