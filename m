From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: fixes
Date: Mon, 28 Jul 2025 19:21:56 +0000
Message-ID: <429160.rc2237649076@nixpkgs.nixlore.dev>
In-Reply-To: <429160.rc2237599554@nixpkgs.nixlore.dev>
References: <429160@nixpkgs.nixlore.dev> <429160.rc2237599554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429160#discussion_r2237649076
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -137,12 +142,14 @@ buildPythonPackage rec {
> [...]
> +
>    meta = {
>      description = "Industrial-strength Natural Language Processing (NLP)";
>      homepage = "https://github.com/explosion/spaCy";
>      changelog = "https://github.com/explosion/spaCy/releases/tag/release-v${version}";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.sarahec ];

It’s true that this can be quite confusing.

Personally, I tend to discourage the use of `with lib;` especially when used in front of attribute sets. The reason is that it brings the entire `lib` namespace into scope, which mixes a large number of attributes with local variables. This creates ambiguity both for contributors and for tooling like IDEs and LSPs, making the code harder to navigatee, specially for newcomers.

That said, I’m more inclined to use with in front of lists than attribute sets. The use of with `lib.maintainers;` is generally accepted in `nixpkgs` because it’s simple, well-scoped, and its contents (maintainer usernames) are just leaf values, so the risk of confusion is much lower.
