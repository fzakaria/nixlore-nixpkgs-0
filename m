From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3arena: flag broken with a friendly message when pak0.pk3 is unavailable
Date: Tue, 16 Jun 2026 21:59:44 +0000
Message-ID: <532468.rc3424288768@nixpkgs.nixlore.dev>
In-Reply-To: <532468.patch.d0d0d13b648c@nixpkgs.nixlore.dev>
References: <532468@nixpkgs.nixlore.dev> <532468.patch.d0d0d13b648c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532468#discussion_r3424288768
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/content/arena.nix b/pkgs/games/quake3/content/arena.nix
> @@ -60,6 +41,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # which case we simply treat the data as unavailable.
> +    problems =
> +      let
> +        probe = builtins.tryEval (
> +          builtins.pathExists (builtins.unsafeDiscardStringContext finalAttrs.src.outPath)
> +        );
> +      in
> +      lib.optionalAttrs (!(probe.success && probe.value)) {

This can be simplified to 
```suggestion
      lib.optionalAttrs (!probe.value) {
```

As `value` is always `false` when `success` is `false`.
