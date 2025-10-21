From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 18:00:53 +0000
Message-ID: <450864.rc2449237982@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449237982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
> @@ -0,0 +1,83 @@
> [...]
> +    /// Process a list of teams and append to the result variable
> +    async function processTeams(teams) {
> +      for (const team of teams) {
> +        core.notice(`Processing team ${team.slug}`)
> +        if (
> +          !excludeTeams
> +            .map((regex) => team.slug.match(regex) != null)
> +            .includes(true)

```suggestion
          !excludeTeams.some((regex) => team.slug.match(regex))
```
