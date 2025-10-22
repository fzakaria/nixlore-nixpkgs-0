From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 16:19:32 +0000
Message-ID: <450864.rc2452640934@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452640934
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
> @@ -0,0 +1,78 @@
> [...]
> +    await processTeams(teams)
> +  })
> +
> +  // Sort the teams by team name
> +  const sorted = Object.keys(result)
> +    .sort()
> +    // biome-ignore lint/performance/noAccumulatingSpread: We don't care about time complexity
> +    .reduce((acc, key) => ({ ...acc, [key]: result[key] }), {})

Same thing here about using mutating to avoid the accidental quadratic nature
