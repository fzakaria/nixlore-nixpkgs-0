From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 21:09:58 +0000
Message-ID: <450864.rc2449711740@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449237982@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449237982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449711740
X-GitHub-Login: infinisil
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

The second suggestion doesn't work, I'll use the first.
```
TypeError: String.prototype.match called on null or undefined
    at match (<anonymous>)
    at Array.some (<anonymous>)
    at processTeams (/home/tweagysil/src/nixpkgs/ci/github-script/get-teams.js:26:27)
    at /home/tweagysil/src/nixpkgs/ci/github-script/get-teams.js:64:11
    at async module.exports (/home/tweagysil/src/nixpkgs/ci/github-script/withRateLimit.js:56:5)
    at async module.exports (/home/tweagysil/src/nixpkgs/ci/github-script/get-teams.js:11:3)
    at async run (file:///home/tweagysil/src/nixpkgs/ci/github-script/run:28:3)
    at async Command.<anonymous> (file:///home/tweagysil/src/nixpkgs/ci/github-script/run:95:5)
```
