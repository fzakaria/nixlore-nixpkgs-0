From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sat, 05 Sep 2026 10:39:33 +0000
Message-ID: <552662.rc3940323148@nixpkgs.nixlore.dev>
In-Reply-To: <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3940323148
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,34 +129,61 @@ tryHashedMirrors() {
> [...]
> +
> +        # Allow command-line override by setting NIX_MIRRORS_$site.
> +        # This is a string we should split, not an array,
> +        # so we don't need arrName here.
> +        varName="NIX_MIRRORS_${site}"
> +        if test -n "${!varName}"; then
> +            IFS=' ' read -r -a mirrorUrls <<< "${!varName}"
> +        fi

According to the implementation, `"NIX_MIRROR_${site}"` can only override the mirror list of sites from `$mirrorListFile`.
A `mirror://` URL with unknown mirror sites will be skipped with a build-time warning, and `"NIX_MIRROR_${site}"` with unknown mirror site will be silently ignored.

This aligns with the base-branch (19 years old) implementation.

Considering this, we could add an additional Bash associative array to mapping all existing mirror sites to the mirror candidate variable name (`"_mirror_${site}"`) and eliminate the risk of `"_mirror_${site}"` abuse.

On the other hand, the base-branch implementation allows people to (hackily) define custom mirror sites by passing an attribute named `${site}` with `<pkgs>.overrideAttrs`.
We are blocking this route with this PR.
Should one wish to define custom mirrors, we/they will need to implement an official interface for it. (Probably in another PR, to control the scope of this one.)
Maybe we could leave comments explaining this.
