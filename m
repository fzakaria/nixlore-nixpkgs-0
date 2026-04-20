From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/parse.nix: Fail on warning
Date: Mon, 20 Apr 2026 20:08:55 +0000
Message-ID: <511836.rc3113372025@nixpkgs.nixlore.dev>
In-Reply-To: <511836.rc3113096302@nixpkgs.nixlore.dev>
References: <511836@nixpkgs.nixlore.dev> <511836.rc3113096302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511836#discussion_r3113372025
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/parse.nix b/ci/parse.nix
> @@ -28,7 +28,15 @@ runCommand "nix-parse-${nix.name}"
> [...]
> +
> +    find . -type f -iname '*.nix' | xargs -P $(nproc) nix-instantiate --parse 2>&1 >/dev/null | {
> +      # We also check for any (deprecation) warnings printed in stdout because otherwise there is no chance at keeping
> +      # Nixpkgs free of them
> +      if grep "warning"; then
> +        echo "Failing due to warnings in stderr" >&2
> +        exit 1
> +      fi

This is bash, so I have no clue *how* it works, however I manually tested it and it somehow seemed to work:

```
error: builder for '/nix/store/g60fjvksc6lvbmh4vj1p8dc222sh9jng-nix-parse-lix-2.95.1.drv' failed with exit code 1;
       last 2 log lines:
       > warning: \p is an ill-defined escape. You can drop the \ and simply write p instead. Use --extra-deprecated-features broken-string-escape to silence this warning.
       > Failing due to warnings in stderr
       For full logs, run:
          nix-store -l /nix/store/g60fjvksc6lvbmh4vj1p8dc222sh9jng-nix-parse-lix-2.95.1.drv
```
