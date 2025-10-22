From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 19:56:44 +0000
Message-ID: <450864.rc2453204098@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2452664798@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2452664798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2453204098
X-GitHub-Login: infinisil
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

It's indeed a bit slow at ~60s, but the code you proposed doesn't work as is, I encourage making a follow-up PR instead :)
