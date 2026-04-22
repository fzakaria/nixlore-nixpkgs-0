From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: provide fallback passthru values on the symlink variant
Date: Wed, 22 Apr 2026 18:19:49 +0000
Message-ID: <503386.rc3126051124@nixpkgs.nixlore.dev>
In-Reply-To: <503386.rc3125280049@nixpkgs.nixlore.dev>
References: <503386@nixpkgs.nixlore.dev> <503386.rc3125280049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503386#discussion_r3126051124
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

> > Are you really proposing that derivation should be changed to depend on both nodejs and nodejs-slim
> 
> More likely it should depend on nodejs-slim and nodejs-slim.npm, nodejs is a nice utility for end users, not so much for derivation authors IMO

Is this documented somewhere? https://nixos.org/manual/nixpkgs/unstable/ and https://nix.dev/search.html?q=nodejs-slim don't mention nodejs-slim at all, and tools like `buildNpmPackage` seems to mostly still use `nodejs` as well?
