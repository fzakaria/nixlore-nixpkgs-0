From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 18:05:50 +0000
Message-ID: <450864.rc2449254818@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449254818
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

```suggestion
            parent: team.parent ? team.parent.slug : null,
```

we could probably just replace `null` with `undefined`, though, which should just omit the field from the json output (probably needs adjustment in nix code, not sure whether an improvement or not):


```suggestion
            parent: team.parent ? team.parent.slug : undefined,
```

Once we do this, we can rewrite with optional chaining:


```suggestion
            parent: team.parent?.slug,
```
