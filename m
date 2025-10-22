From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 16:29:23 +0000
Message-ID: <450864.rc2452664798@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452664798
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
> @@ -0,0 +1,78 @@
> [...]
> +          // biome-ignore lint/performance/noAccumulatingSpread: We don't care about time complexity
> +          .reduce((acc, user) => ({ ...acc, [user.login]: user.id }), {})
> +      )
> +    }
> +
> +    /// Process a list of teams and append to the result variable
> +    async function processTeams(teams) {
> +      for (const team of teams) {

If this is slow (likely will not be) we can do something like the following. Note that this code is definitely not tested, just sketched out off the top of my head.

```javascript
async function processTeamsParallel(teams, result = {}) {
  if (teams.length === 0) return result;

  // Process all teams at this level in parallel
  await Promise.all(
    teams.map(async (team) => {
      core.notice(`Processing team ${team.slug}`);

      // Skip excluded teams
      if (excludeTeams.some((r) => r.test(team.slug))) return;

      // Fetch members and maintainers concurrently
      const [members, maintainers] = await Promise.all([
        github
          .paginate(github.rest.teams.listMembersInOrg, {
            org: context.repo.owner,
            team_slug: team.slug,
            role: "member",
          })
          .then(makeUserSet),
        github
          .paginate(github.rest.teams.listMembersInOrg, {
            org: context.repo.owner,
            team_slug: team.slug,
            role: "maintainer",
          })
          .then(makeUserSet),
      ]);

      result[team.slug] = {
        id: team.id,
        name: team.name,
        description: team.description,
        members,
        maintainers,
      };

      // Recurse into child teams
      const children = await github.paginate(
        github.rest.teams.listChildInOrg,
        {
          org: context.repo.owner,
          team_slug: team.slug,
        }
      );

      await processTeamsParallel(children, result);
    })
  );

  return result;
}
```
