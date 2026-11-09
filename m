From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: properly handle NixOS modules imported by directory name
Date: Mon, 09 Nov 2026 22:54:48 +0000
Message-ID: <585212.rc4518963898@nixpkgs.nixlore.dev>
In-Reply-To: <585212.rc4513641098@nixpkgs.nixlore.dev>
References: <585212@nixpkgs.nixlore.dev> <585212.rc4513641098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585212#discussion_r4518963898
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -114,10 +114,21 @@ let
> [...]
> +  # in the `file` argument, it will be represented by the full path to default.nix.
> +  # If `file` ends with "/default.nix", we need to match against both.
> +  ownersFor =
> +    owners: file:
> +    (owners.${file} or [ ])
> +    ++ lib.optionals (lib.hasSuffix "/default.nix" file) (
> +      owners.${lib.removeSuffix "/default.nix" file} or [ ]
> +    );

Preliminarily, my function name was misleading, which may have resulted in some confusion. This function is for maintainers of NixOS modules only, not OWNERS.

Given that, I think that the answer to
> should we resolve owners for every segment of the filepath

is "not now". The OWNERS file supports this if it's needed, of course, but this seems like more trouble than it's worth for most cases. And I don't feel bad about special-casing this in CI because Nix special-cases it too (indeed, there would be no need for this PR if Nix didn't special-case `default.nix`).
