From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 17:40:06 +0000
Message-ID: <450864.rc2449175385@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449175385
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team-sync.yml b/.github/workflows/team-sync.yml
> @@ -0,0 +1,77 @@
> [...]
> +        run: |
> +          name="${APP_SLUG}[bot]"
> +          userId=$(gh api "/users/$name" --jq .id)
> +          email="$userId+$name@users.noreply.github.com"
> +          echo "git-string=$name <$email>" >> "$GITHUB_OUTPUT"
> +        env:
> +          GH_TOKEN: ${{ steps.sync-token.outputs.token }}
> +          APP_SLUG: ${{ steps.sync-token.outputs.app-slug }}

nit:

We had a refactor commit, which moved all `env:` before `run:`. This makes these things much easier to read. Let's keep this consistency here.
```suggestion
      - name: Get GitHub App User Git String
        id: user
        env:
          GH_TOKEN: ${{ steps.sync-token.outputs.token }}
          APP_SLUG: ${{ steps.sync-token.outputs.app-slug }}
        run: |
          name="${APP_SLUG}[bot]"
          userId=$(gh api "/users/$name" --jq .id)
          email="$userId+$name@users.noreply.github.com"
          echo "git-string=$name <$email>" >> "$GITHUB_OUTPUT"
```
