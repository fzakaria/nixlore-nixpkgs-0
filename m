From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/problems: add problems.licenseless
Date: Tue, 17 Nov 2026 09:37:09 +0000
Message-ID: <588311.rc4597726093@nixpkgs.nixlore.dev>
In-Reply-To: <588311.patch.38d33f5ee470@nixpkgs.nixlore.dev>
References: <588311@nixpkgs.nixlore.dev> <588311.patch.38d33f5ee470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588311#discussion_r4597726093
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
> @@ -96,6 +96,18 @@ rec {
> [...]
> +      isUnique = false;
> +      nixpkgsInternalUseAllowed = true;
> +      automatic = {
> +        condition =
> +          # Just like maintainerless, we detect actual packages by checking for FODs and meta.description.
> +          config: attrs:
> +          (attrs.meta.license or [ ] == [ ]) && (!attrs ? outputHash) && (attrs ? meta.description);
> +        value.message = "This package has no declared license, i.e. an empty `meta.license` attribute.";

I do think it work as a current hack to avoid false-positives, but i'd like to open the discussion on creating a better filter, which would also benefit `maintainerless` check.

Using this filter currently exclude ~90% of the package list [i provided in the issue](https://github.com/NixOS/nixpkgs/issues/43716#issuecomment-6887058897) (some of them should be excluded, like `tests.*`). However, there are cases to consider:

- Some packages do not have either `description` or license set, like [`vscode-extensions.ethansk.restore-terminals`](https://github.com/NixOS/nixpkgs/blob/597c3a080ec600d61d95c3fe450a2998224e42d0/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix) or the generated `sbclPackages` package set (which consitute ~60% of licenseless packages).
- We also expose things build from trivial-builders as packages (indexed on search) without meta field set. Should they be taken into account or ignored? [`rss-bridge-cli`](https://github.com/NixOS/nixpkgs/blob/597c3a080ec600d61d95c3fe450a2998224e42d0/pkgs/by-name/rs/rss-bridge-cli/package.nix#L28) uses `overrideAttrs` to set `description` and `license`, while [`xdummy`](https://github.com/NixOS/nixpkgs/blob/597c3a080ec600d61d95c3fe450a2998224e42d0/pkgs/by-name/xd/xdummy/package.nix#L94) to not set anything.
- Hooks generally do not have descriptions. There are multiple of them having the license set to `lib.licenses.mit` as they are part of nixpkgs. [`yarnBuildHook`](https://github.com/NixOS/nixpkgs/blob/597c3a080ec600d61d95c3fe450a2998224e42d0/pkgs/build-support/node/fetch-yarn-deps/default.nix#L192) have both description and license, and [`installFonts`](https://github.com/NixOS/nixpkgs/blob/597c3a080ec600d61d95c3fe450a2998224e42d0/pkgs/by-name/in/installFonts/package.nix#L10) even have `meta.maintainer` set
