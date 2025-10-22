From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 15:06:20 +0000
Message-ID: <450864.rc2452430862@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452430862
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,76 @@
> [...]
> +          APP_SLUG: ${{ steps.sync-token.outputs.app-slug }}
> +        run: |
> +          name="${APP_SLUG}[bot]"
> +          userId=$(gh api "/users/$name" --jq .id)
> +          email="$userId+$name@users.noreply.github.com"
> +          echo "git-string=$name <$email>" >> "$GITHUB_OUTPUT"
> +      - name: Create Pull Request
> +        uses: peter-evans/create-pull-request@271a8d0340265f705b14b6d32b9829c1cb33d45e # v7.0.8

Fun fact: this is the first use of `create-pull-request` in Nixpkgs CI!
