From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 15:06:09 +0000
Message-ID: <444603.rc2365673359@nixpkgs.nixlore.dev>
In-Reply-To: <444603.rc2365632157@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.rc2365632157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365673359
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/belcard/default.nix b/pkgs/applications/networking/instant-messengers/linphone/belcard/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # tests
> +  belcard,
> +  testers,
> +}:
> +mkLinphoneDerivation {
> +  pname = "belcard";
> +

This would necessitate ignoring the passed `version` in favor of `linphoneVersion` within `mkLinphoneDerivation`, which I think forms kind of an anti-pattern. Otherwise maintainers run the risk of accidentally specifying a version in a new package manually, which would result in a failed build.

Other similar scopes like KDE also don't have this, for examples search the repo for invocations of `mkKdeDerivation`.
