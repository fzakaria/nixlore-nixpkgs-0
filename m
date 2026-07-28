From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:33 +0000
Message-ID: <504804.rc3668510150@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007296325@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007296325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668510150
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute3/package.nix b/pkgs/by-name/lu/lute3/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  japaneseSupport ? true,
> +  mecab,
> +}:
> +let
> +  version = "3.10.1";
> +  python = python3.override {
> +    packageOverrides = after: before: {
> +      platformdirs = before.platformdirs.overridePythonAttrs (

`platformdirs_3` doesn't exist in master, and the PR you linked (#421201) is actually *pkgs/README.md: discourage overrideAttrs within Nixpkgs* — so there was nothing to point at.

Rather than add a stale platformdirs 3.x to Nixpkgs, I dropped the pin: lute3's only use is `from platformdirs import PlatformDirs`, which is unchanged in 4.x. The upper bound is now relaxed with `pythonRelaxDeps` and the package builds and tests green against platformdirs 4.10.0. Happy to add a versioned package instead if you'd still prefer that.
