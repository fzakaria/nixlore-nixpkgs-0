From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: provide fallback passthru values on the symlink variant
Date: Wed, 22 Apr 2026 18:49:50 +0000
Message-ID: <503386.rc3126219997@nixpkgs.nixlore.dev>
In-Reply-To: <503386.rc3125280049@nixpkgs.nixlore.dev>
References: <503386@nixpkgs.nixlore.dev> <503386.rc3125280049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503386#discussion_r3126219997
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

> But with this change it's not breaking anymore, right? or are you planning to remove the fallback eventually?

True it's meant to be non-breaking, although there might be edge-cases I did not consider and there might be breaking changes in the future (non planned atm, but if e.g. `symlinkJoin` later adds an attribute on `nodejs`, we couldn't support both)



> Is this documented somewhere?

Documentation could certainly be improved, I'm afraid it's only documented in the changelog and the warning we're adding in this PR.

> tools like `buildNpmPackage` seems to mostly still use `nodejs` as well

Hopefully it can updated at some point, I didn't come around to it (yet)
