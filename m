From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Sat, 10 Jan 2026 02:50:36 +0000
Message-ID: <478539.rc2678250314@nixpkgs.nixlore.dev>
In-Reply-To: <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2678250314
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -166,6 +168,57 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +Not all kinds can be manually specified in `meta.problems`, and some kinds can exist only up to once per package.
> +Currently, the following problem kinds are known (with more reserved to be added in the future):
> +
> +- "removal": The package is planned to be removed some time in the future. Unique.
> +- "deprecated": The package relies on software which has reached its end of life.
> +- "maintainerless": Automatically generated for packages with `meta.maintainers == []`. Unique, not manually specifiable.
> +
> +Each problem has a handler that deals with it, which can be one of "error", "warn" or "ignore".

Nit: I think I'd prefer if this was called "severity".

Declaring what it *is* rather than what should be done with it feels more right to me.
