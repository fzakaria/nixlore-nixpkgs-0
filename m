From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Mon, 27 Oct 2025 18:17:49 +0000
Message-ID: <450864.rc2466629364@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2466629364
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,80 @@
> [...]
> +          permission-administration: read
> +          permission-members: read
> +      - name: Fetch source
> +        uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
> +        with:
> +          sparse-checkout: |
> +            ci/github-script
> +            maintainers/github-teams.json

I think this fails the [new zizmor check](https://github.com/NixOS/nixpkgs/pull/396451) now, you might need to rebase and run treefmt again to see what exactly you need to change. My bet is this:


```suggestion
      - name: Fetch source
        uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
        with:
          persist-credentials: false
          sparse-checkout: |
            ci/github-script
            maintainers/github-teams.json
```
