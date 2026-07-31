From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 22:12:45 +0000
Message-ID: <547493.rc3693658412@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3690421486@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3690421486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693658412
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "kenjutu-kjn";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Yuki-bun";
> +    repo = "kenjutu";
> +    rev = "797c7a8f220d3202f7b94100a4e89721b3b2bf01";

> commit shas are unique for a given change whereas tags have crud-like operators which does not guarantee reproducibility, hence my preference.

This statement is true.
However, using git tags in nix derivation has other advantages. Mainly, it prevents people from having to go and find whatever is the commit sha for a given release.
This is surely why it was decided that we would go with that in nixpkgs.
As you mentioned, it does have the drawback of not being immutable. Yet, FOD hashes are here to somehow limit the damage in this case.

The reason why I'm asking you to change is not because you're wrong, but because if everyone applies his own preferences in a code base of this scale, it becomes an absolute mess. Hence the presence of guidelines.

Sorry if I sounded too close-minded in my first reply :)
