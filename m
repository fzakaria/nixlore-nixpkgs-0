From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Sat, 10 Jan 2026 02:01:10 +0000
Message-ID: <478539.rc2678174185@nixpkgs.nixlore.dev>
In-Reply-To: <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2678174185
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -166,6 +168,57 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +
> +A package may have several problems associated with it.
> +These can be either manually declared in `meta.problems`, or automatically generated from its other `meta` attributes.
> +Each problem has a name, a "kind", a message, and optionally a list of URLs.
> +Not all kinds can be manually specified in `meta.problems`, and some kinds can exist only up to once per package.
> +Currently, the following problem kinds are known (with more reserved to be added in the future):
> +
> +- "removal": The package is planned to be removed some time in the future. Unique.

What would the process for "removal" being set look like?

More specifically:
* When would we remove a package directly, and when would we set this attribute instead?
* Would people be expected to create a PR to set this attribute on unstable, wait X weeks/months, and then create a second to implement the removal?
* How long should this attribute be set for, before implementing the removal?
* Should the setting of this attribute be backported to stable?
* If a package is dropped directly on unstable, should this attribute be set on stable?
