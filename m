From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: provide fallback passthru values on the symlink variant
Date: Wed, 22 Apr 2026 16:13:31 +0000
Message-ID: <503386.rc3125354184@nixpkgs.nixlore.dev>
In-Reply-To: <503386.rc3125280049@nixpkgs.nixlore.dev>
References: <503386@nixpkgs.nixlore.dev> <503386.rc3125280049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503386#discussion_r3125354184
X-GitHub-Login: aduh95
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

The value of the warning is to let folks know they are being affected by the breaking change. IMO Nix authors would likely prefer depend directly on the slim variant and be more explicit – less surprises, especially if e.g. `nodejs` in the future is getting new attribute values that no longer aligns with the slim variant. Also I think there's value for the whole ecosystem to migrate as well, otherwise we'll have to mutate both variants forever.

I think this PR offers a solution to unbreak most users, without introducing "magic" behavior to try to hide the breaking change, so I don't really understand what would be the reason not to do it.

> Are you really proposing that derivation should be changed to depend on both `nodejs` and `nodejs-slim`

More likely it should depend on `nodejs-slim` and `nodejs-slim.npm`, `nodejs` is a nice utility for end users, not so much for derivation authors IMO
