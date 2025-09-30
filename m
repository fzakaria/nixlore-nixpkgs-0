From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 07:50:07 +0000
Message-ID: <447375.rc2390204245@nixpkgs.nixlore.dev>
In-Reply-To: <447375.rc2390057132@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev> <447375.rc2390057132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#discussion_r2390204245
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soqt/package.nix b/pkgs/by-name/so/soqt/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  propagatedBuildInputs = [
> +    coin3d
> +    qt6.qtbase
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  passthru.tests = {

Repology is ultimately piggy-backing off of other package repositories. The information there relies on scraping what repositories package, and by definition repology updates will never be the fastest.

PyPI only works for python packages, which the `soqt` package is not.

An update script is never actually *required*, but it copes decently enough with github sources, so adding it for things that have github fetchers and do tags upstream is rarely a mistake.
