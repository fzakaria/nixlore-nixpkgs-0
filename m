From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: provide fallback passthru values on the symlink variant
Date: Wed, 22 Apr 2026 16:00:52 +0000
Message-ID: <503386.rc3125280049@nixpkgs.nixlore.dev>
In-Reply-To: <503386.patch.5c18db240103@nixpkgs.nixlore.dev>
References: <503386@nixpkgs.nixlore.dev> <503386.patch.5c18db240103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503386#discussion_r3125280049
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
> @@ -3,12 +3,47 @@
> [...]
> +}).overrideAttrs
> +  (nodejs: {
> +    passthru =
> +      (builtins.listToAttrs (
> +        map
> +          (name: {
> +            inherit name;
> +            value = lib.warn "Use nodejs-slim.${name} instead of nodejs.${name}" nodejs-slim.${name};

I don't understand why you want to push people to use `nodejs-slim` so hard.

What if there's a derivation that depends on `nodejs` and uses `nodejs.src`. Are you really proposing that derivation should be changed to depend on both `nodejs` and `nodejs-slim`, use `nodejs-slim.src`, and update all the call sites where the `nodejs` parameter is overridden to also override the `nodejs-slim` parameter? The latter seems really awkward and error-prone to me.
