From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Sat, 24 Jan 2026 21:56:00 +0000
Message-ID: <483150.rc2724646880@nixpkgs.nixlore.dev>
In-Reply-To: <483150.patch.fdf6dbde9f23@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev> <483150.patch.fdf6dbde9f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#discussion_r2724646880
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -47,26 +41,21 @@ let
> [...]
> -  # to what upstream still calls it. Apply this patch to scipopt-scip.
>    scipopt-scip' = scipopt-scip.overrideAttrs (old: {
> -    patches = old.patches or [ ] ++ [
> -      # from https://github.com/google/or-tools/commit/77a28070b9c4c83995ac6bbfa9544722ff3342ce#diff-c95174a817e73db366d414af1e329c1856f70e5158ed3994d43da88765ccc98f
> -      # and updated with https://github.com/google/or-tools/pull/4932/files#diff-e6b0a69b2e4b97ec922abc459d909483d440a1e0d2868bed263927b106b6efe6
> -      ./scip.patch
> -    ];
> -    # Their patch forgets to find_package() soplex, bring it back.

Why are you removing all the comments that give context around the patches?
(same above and below).
