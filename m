From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: properly handle NixOS modules imported by directory name
Date: Wed, 11 Nov 2026 20:17:17 +0000
Message-ID: <585212.rc4542831011@nixpkgs.nixlore.dev>
In-Reply-To: <585212.rc4513641098@nixpkgs.nixlore.dev>
References: <585212@nixpkgs.nixlore.dev> <585212.rc4513641098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585212#discussion_r4542831011
X-GitHub-Login: MattSturgeon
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

Initially, I _was_ in favour of resolving maintainers from every segment of the path, because I was imagining directory entries as maintainers of the subtree beneath them. Thinking about it more, that doesn't make sense for `meta.maintainers`: it represents maintainers for individual modules. Importing a directory still resolves to a single module, `default.nix`; the directory path is just an artifact of how that module was imported.

In theory, someone could explicitly supply a definition location, e.g. `meta.maintainers = mkDefinition { file = "some/dir"; value = [ some.maintainer ]; };`. Clearly, that's not a supported use-case, and I agree that `OWNERS` is where directory-based ownership should live.

On reflection, special handling of directory locations and their `default.nix` files seems like the best approach. The alternative would be to improve how the module system sets default module locations, but that has wider implications, including performance costs.
