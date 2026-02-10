From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Tue, 10 Feb 2026 15:11:23 +0000
Message-ID: <487791.c3878366176@nixpkgs.nixlore.dev>
In-Reply-To: <487791@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#issuecomment-3878366176
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you should forwards this to #485742 as a question, so that a decision is taken on what to do! They could be other packages in similar scenarios

Raised the question as https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3865451252

While I think we still need a general solution;[^1] I wonder if, for treefmt-nix specifically, we could use a composed version with a similar syntax to nixpkgs' usual "unstable version" (`<base-version>-unstable-<date>`)?

E.g. `<treefmt-version>-nixfmt-<nixfmt-version>`. That'd currently be `2.4.0-nixfmt-1.2.0`.

This _will_ need changes to `treefmt.withConfig`, to make defining `name` optional (and/or allow defining `pname` & `version` options). If we agree with this direction I will work on that.

[^1]: IMO the best solution would be if services like repology could understand packages without versions, like search.nixos.org already does.
