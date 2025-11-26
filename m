From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylance-cli: 0.7.1 -> 0.7.4, add version test
Date: Wed, 26 Nov 2025 11:11:20 +0000
Message-ID: <464612.rc2564565771@nixpkgs.nixlore.dev>
In-Reply-To: <464612.rc2564327665@nixpkgs.nixlore.dev>
References: <464612@nixpkgs.nixlore.dev> <464612.rc2564327665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464612#discussion_r2564565771
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylance-cli/package.nix b/pkgs/by-name/st/stylance-cli/package.nix
> @@ -2,17 +2,26 @@
>    lib,
>    rustPlatform,
>    fetchCrate,
> +  testers,
>  }:
> -rustPlatform.buildRustPackage rec {
> +let
>    pname = "stylance-cli";

> Is there some consensus around this?

No, if you put it that way, I will tell you that consensus is a lot less than you think. For example, in principle, I can't even prevent you from writing like this:

```nix
{
  lib,
  rustPlatform,
  fetchCrate,
  testers,
}:
let
  pkg = rustPlatform.buildRustPackage {
      pname = "stylance-cli";
      version = "0.7.4";

      src = fetchCrate {
        inherit (pkg) pname version;
        hash = "sha256-lGgKmNqZ0nflVAM3GMDwGgxnXyLCqVz1bTUsvabXmj8=";
      };

      cargoHash = "sha256-HWZQNEKTyNnmA1twN5cfo5RY2tOeCnL6zEp+M4F+Tqg=";

      passthru.tests.testVersion = testers.testVersion { package = pkg; };

      meta = {
        description = "Library and cli tool for working with scoped CSS in rust";
        mainProgram = "stylance";
        homepage = "https://github.com/basro/stylance-rs";
        changelog = "https://github.com/basro/stylance-rs/blob/v${pkg.version}/CHANGELOG.md";
        license = with lib.licenses; [ mit ];
        maintainers = with lib.maintainers; [ dav-wolff ];
      };
    }
in
pkg
```

This is a reasonable format. Two or three years ago, many people insisted that this format was the best, but no consensus was reached. It’s just that very few people use it now. I think you can probably see why.

> when the issue (#310373) is still open

Because consensus isn't made.

> and plenty of other packages (I think the majority), including new ones, don't use finalAttrs for this either.

Not majority, not even plenty of, from my view. Not that I'm trying to refute what you said, but that's just my observation, and I need to adjust my specs based on the community's preferences.

> Also, should `finalAttrs` be used for `meta.changelog` as well then?

Yes

> Does it make sense to update the changelog link to something that probably doesn't even exist, just because someone decided to override the version for their patched package?

I haven't seen such practice and I doubt if it is even worth discussing. Maybe you want to mention `nix-env`?

I need to clarify that the reason I want you to change to finalAttrs is because you are mixing let ... in and finalAttrs, which looks redundant. If you think `rec` is better, then `rec` is better. If you think it's okay to just use let in, you just use let... in.
