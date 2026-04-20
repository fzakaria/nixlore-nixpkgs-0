From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/parse.nix: Fail on warning
Date: Mon, 20 Apr 2026 19:26:19 +0000
Message-ID: <511836.rc3113139302@nixpkgs.nixlore.dev>
In-Reply-To: <511836.patch.1edb73a7fe0f@nixpkgs.nixlore.dev>
References: <511836@nixpkgs.nixlore.dev> <511836.patch.1edb73a7fe0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511836#discussion_r3113139302
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/parse.nix b/ci/parse.nix
> @@ -28,7 +28,15 @@ runCommand "nix-parse-${nix.name}"
> [...]
>      # across different implementations / versions, not about providing the best DX.
>      # Returning all parse errors requires significantly more resources.
> -    find . -type f -iname '*.nix' | xargs -P $(nproc) nix-instantiate --parse >/dev/null
> +
> +    find . -type f -iname '*.nix' | xargs -P $(nproc) nix-instantiate --parse 2>&1 >/dev/null | {
> +      # We also check for any (deprecation) warnings printed in stdout because otherwise there is no chance at keeping
> +      # Nixpkgs free of them
> +      if grep "warning"; then

`builtins.trace` and `builtins.warn` also print to stderr, so this may false positives on unrelated eval warnings and any trace that includes the substring `"warning"`?

If the goal is to only fail on lix deprecation warnings, we need to be more specific.
