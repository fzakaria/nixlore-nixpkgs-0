From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 09:43:49 +0000
Message-ID: <450864.rc2422691467@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422691467
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team-sync.yml b/.github/workflows/team-sync.yml
> @@ -0,0 +1,70 @@
> [...]
> +      - uses: actions/create-github-app-token@67018539274d69449ef7c02e8e71183d1719ab42 # v2.1.4
> +        id: team-token
> +        with:
> +          app-id: ${{ vars.OWNER_APP_ID }}
> +          private-key: ${{ secrets.OWNER_APP_PRIVATE_KEY }}
> +          # This app is for repo admin-level permissions (for getting teams with repo access) and organisation-level (for getting team members)
> +          # None of which seem expressible with the permission-* settings
> +          # permission-???

In `reviewers.yml` I am using these:

https://github.com/NixOS/nixpkgs/blob/879859c12de8b38104e826b7189bdf58e7cdd3ec/.github/workflows/reviewers.yml#L51-L58
