From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfizz-ui: new package, to reflect the upstream split of sfizz
Date: Sat, 13 Dec 2025 10:38:19 +0000
Message-ID: <457744.rc2616225815@nixpkgs.nixlore.dev>
In-Reply-To: <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
References: <457744@nixpkgs.nixlore.dev> <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457744#discussion_r2616225815
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  pango,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sfizz-ui";
> +  # Actually 1.2.3 plus a few commits:
> +  version = "1.2.3a";

Is `1.2.3a` something upstream uses?
- If so, use their tag instead of hardcoding `src.rev`
- If not, and you want to ship a patch that has not been released yet, then you have two solutions:
  1. Use the latest release and add the relevant patch using `fetchpatch` if it applies correctly
  2. Otherwise, you can ship a more recent commit, but then set the version to `1.2.3-unstable-202X-YY-ZZ` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) with the date of the commit you choose. Don't forget to add a comment motivating this approach, and maybe a link to the PR of the patch in question.
