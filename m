From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pr: fix condition for no-pr-failures job
Date: Tue, 12 Aug 2025 13:43:12 +0000
Message-ID: <433097.rc2269896059@nixpkgs.nixlore.dev>
In-Reply-To: <433097.patch.d1bb35448a58@nixpkgs.nixlore.dev>
References: <433097@nixpkgs.nixlore.dev> <433097.patch.d1bb35448a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433097#discussion_r2269896059
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -160,7 +160,11 @@ jobs:
> [...]
>      # This would prevent all PRs from merging.
>      name: no PR failures
> -    if: ${{ cancelled() || failure() }}
> +    # A single job is "cancelled" when it hits its timeout. This is not the same
> +    # as "skipped", which happens when the `if` condition doesn't apply.
> +    # The "cancelled()" function only checks the whole workflow, but not individual
> +    # jobs.
> +    if: ${{ failure() || contains(needs.*.result, 'cancelled') }}

[Looks like others are doing similarly across GitHub](https://github.com/search?q=%22contains%28needs.*.result%2C+%27cancelled%27%29%22+path%3A*.yml+path%3A%2F.github&type=Code&ref=advsearch&l=&l=).
