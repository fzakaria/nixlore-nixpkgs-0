From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:59:51 +0000
Message-ID: <451168.rc2423421126@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423201170@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423201170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423421126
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

Here's the code that generates the maintainer info:

https://github.com/NixOS/nixpkgs/blob/07780cfad8348c9aa80f322f8cab5454879e2f4c/.github/workflows/eval.yml#L208-L213

It explicitly mentions taking this from the target branch for that purpose.
