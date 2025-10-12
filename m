From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:15:58 +0000
Message-ID: <451168.rc2423399882@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423201170@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423201170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423399882
X-GitHub-Login: wolfgangwalther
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

I'm pretty sure that `maintainers` doesn't contain newly added packages - the current set of maintainers is taken from the target branch, not the merge commit. Thus new packages should not become eligible.
