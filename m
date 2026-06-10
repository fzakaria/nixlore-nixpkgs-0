From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Wed, 10 Jun 2026 10:29:35 +0000
Message-ID: <526688.rc3387494589@nixpkgs.nixlore.dev>
In-Reply-To: <526688.rc3376617246@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev> <526688.rc3376617246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#discussion_r3387494589
X-GitHub-Login: SFrijters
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

Ah, so it is. Simplified the expession.
