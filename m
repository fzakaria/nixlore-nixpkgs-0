From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud{32,33}: move to pkgs/by-name
Date: Thu, 12 Mar 2026 22:28:15 +0000
Message-ID: <498519.c4050629670@nixpkgs.nixlore.dev>
In-Reply-To: <498519@nixpkgs.nixlore.dev>
References: <498519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498519#issuecomment-4050629670
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in particular disappointed that I'm being told repeatedly that by-name is the way to go for everything and whenever it's about versioned attributes, I get the same suggestions as e.g. in #481104.

As a default, by-name *is* the direction we should be heading. That doesn't mean it handles all scenarios perfectly yet.

The suggestions mentioned there are essentially workarounds for limitations in the current by-name structure. If there are cases where by-name handles things poorly (for example versioned attributes like `foo_24`, or scoped sets like `python3Packages`), the right approach would be to open an issue or proposal to improve the model or introduce alternatives. Those discussions are easier to have outside individual PRs.

> I question more uses of `overrideAttrs` in nixpkgs

The guidance about avoiding `overrideAttrs` is mostly written with dependency overrides in mind. In this case the variants are closely related, share the same maintainer, and the override is trivial, so the usual downsides don't really apply.

Edit: related to https://github.com/NixOS/nixpkgs-vet/issues/205

> I also question the usefulness of having the code cluttered over four directories

I agree this is one of the main pain points of by-name today. The layout works well for individual packages but less well for groups of closely related variants. I'm not aware of an existing proposal addressing that yet, and it likely deserves a separate discussion.

It's also worth noting that there is currently no requirement to migrate packages into by-name, precisely because it still has rough edges and does not cover every packaging pattern well.

---

To clarify: I'm only responding to the CI-team ping here. I'm not advocating for or against this PR. I'll leave value judgments about the change itself to the package maintainers.
