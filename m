From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ci/eval,release}: migrate supported systems to `top-level`
Date: Sun, 22 Feb 2026 20:04:00 +0000
Message-ID: <492103.rc2838448642@nixpkgs.nixlore.dev>
In-Reply-To: <492103@nixpkgs.nixlore.dev>
References: <492103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492103#discussion_r2838448642
X-GitHub-Login: wolfgangwalther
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

You can save running an extra job by just doing an API call to get that file from the right branch in the prepare jobs and then pass on the `systems` value the same as before.

Example here: https://github.com/NixOS/nixpkgs/blob/027294e8c9af1cfd91c98dc6c14995930371714c/.github/actions/checkout/action.yml#L44-L57
