From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ci/eval,release}: migrate supported systems to `top-level`
Date: Wed, 25 Feb 2026 12:05:50 +0000
Message-ID: <492103.rc2852651335@nixpkgs.nixlore.dev>
In-Reply-To: <492103.rc2838448642@nixpkgs.nixlore.dev>
References: <492103@nixpkgs.nixlore.dev> <492103.rc2838448642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492103#discussion_r2852651335
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -139,14 +136,36 @@ jobs:
> [...]
> +
> +      - name: Load supported systems
> +        id: systems
> +        # We need to use jq here to ensure the output is one line.
> +        run: |
> +          jq -r '"systems=\(@json)"' \
> +            trusted/pkgs/top-level/release-supported-systems.json \
> +            >> "$GITHUB_OUTPUT"

Oh, I migrated this to the API but missed the part about doing it in the prepare job… I’ll fix that now. I also split that part into https://github.com/NixOS/nixpkgs/pull/493997 so that we don’t break CI on any branch with the file migration.
