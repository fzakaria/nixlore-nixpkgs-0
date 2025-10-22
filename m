From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 07:47:59 +0000
Message-ID: <450864.rc2450743764@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449254818@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449254818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2450743764
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
> @@ -0,0 +1,83 @@
> [...]
> +          )
> +          result[team.slug] = {
> +            description: team.description,
> +            id: team.id,
> +            maintainers,
> +            members,
> +            name: team.name,
> +            parent: team.parent != null ? team.parent.slug : null,

> Though I gotta say that currently the `parent` field is not actually used for anything and frankly I can't think of a use case. It's really just there for completeness and I'm happy to remove it if wanted.

Let's remove it then, I'd say - we can always add it back in once we need it.

> Technically the `permission` field is also unnecessary from a code perspective, but from a social perspective it's useful to know who has which access level

What does `permission: pull` even *mean*? Are there any other values?

I don't see the value of the field, yet - of course, because I don't understand what it means.
