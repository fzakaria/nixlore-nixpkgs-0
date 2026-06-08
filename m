From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Mon, 08 Jun 2026 22:02:55 +0000
Message-ID: <526688.rc3376617246@nixpkgs.nixlore.dev>
In-Reply-To: <526688.patch.e858e80fb18c@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev> <526688.patch.e858e80fb18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#discussion_r3376617246
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
> @@ -42,15 +42,34 @@ wrapGApp() {
> [...]
> +        local -a allowedOutputs
> +        concatTo allowedOutputs wrapGAppsInOutputs
> +        for allowedOutput in "${allowedOutputs[@]}"; do
> +            [ "$allowedOutput" = "$output" ] && return 0
> +        done
> +    else
> +        # If we have multiple outputs, $outputBin is set, otherwise use the only possible output 'out'
> +        [ "${outputBin:-out}" = "$output" ] && return 0

`outputBin` is always set regardless of the number of outputs.
