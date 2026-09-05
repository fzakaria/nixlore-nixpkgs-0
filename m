From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sat, 05 Sep 2026 15:10:23 +0000
Message-ID: <552662.rc3941034171@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3940323148@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3940323148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3941034171
X-GitHub-Login: SFrijters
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

> According to the implementation, `"NIX_MIRROR_${site}"` can only override the mirror list of sites from `$mirrorListFile`.

This matches the implementation on the nix side I think: in `resolveUrl`: `mirrorList = mirrors."${mirrorName}" or (throw "unknown mirror:// site ${mirrorName}");`. I'm not sure if this function is meant to be used or just a debugging / testing tool: it's exposed via `passthru` but not used in nixpkgs outside the tests. `impureEnvVars` will also not allow any unknown sites.

> A `mirror://` URL with unknown mirror sites will be skipped with a build-time warning, and `"NIX_MIRROR_${site}"` with unknown mirror site will be silently ignored.
> This aligns with the base-branch (19 years old) implementation.

The new implementation that I'll be pushing will allow for arbitrary `NIX_MIRROR_${site}` to be set and used even if one uses a custom site name that does not appear in the mirrorsList and should still respect the same precedence rules as before (env before file).

> Considering this, we could add an additional Bash associative array to mapping all existing mirror sites to the mirror candidate variable name (`"_mirror_${site}"`) and eliminate the risk of `"_mirror_${site}"` abuse.

I think I understand want you want here, but I went the other way, see above and below - I don't think we should ban that.

> On the other hand, the base-branch implementation allows people to (hackily) define custom mirror sites by passing an attribute named `${site}` with `<pkgs>.overrideAttrs`. We are blocking this route with this PR. Should one wish to define custom mirrors, we/they will need to implement an official interface for it. (Probably in another PR, to control the scope of this one.) Maybe we could leave comments explaining this.

I'm not sure how "official" this would be, but `derivationArgs.env.NIX_MIRROR_${site}` should now work as a replacement for overriding `${site}`. See also the new test I added (these tests are getting progressively more dirty to work around the edges of the implementation)...

Alternatively / additionally, we could add `extraMirrors` to the arguments of the `fetchurl` derivation (inherited from `nixpkgs.config` by default, or empty by default), and
```
  mirrors = import ./mirrors.nix // {
    inherit hashedMirrors;
  } // extraMirrors;
```
But that still would not allow for ad-hoc mirrors via env variables on its own.
