From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 23:09:15 +0000
Message-ID: <500971.rc2968333928@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2968333928
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -100,6 +230,190 @@ def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool
> [...]
> +    ...             "onFeatures": ["feat_b", "feat_b2"],
> +    ...             "paths": [b1, b2],
> +    ...             "unsafeFollowSymlinks": True,
> +    ...         },
> +    ...     }
> +    ...     results_empty = subst_results(match_mounts(allowed_patterns, []))
> +    ...     results_a = subst_results(match_mounts(allowed_patterns, ["feat_a"]))
> +    ...     results_b = subst_results(match_mounts(allowed_patterns, ["feat_b2"]))

- The latter two tests are really about what's currently called `validate_mounts` rather than about `match_mounts`
- `match_mounts`'s tests, otoh, should cover something like "we request 2 features out of 3"
