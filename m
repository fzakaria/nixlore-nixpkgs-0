From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:05:23 +0000
Message-ID: <451168.rc2423201170@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423201170
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -0,0 +1,249 @@
> [...]
> +
> +  const eligible = new Set(
> +    Object.entries(maintainers)
> +      .filter(([, maintainedPackages]) =>
> +        packages.isSubsetOf(new Set(maintainedPackages)),
> +      )
> +      .map(([maintainer]) => Number.parseInt(maintainer, 10)),
> +  )

This will count newly‐added packages as eligible, right? That’s not an issue right now, because @r-ryantm never adds packages and committers could do whatever they want anyway, but might become one in future.
