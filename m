From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] util-macros: refactor
Date: Mon, 18 Aug 2025 17:22:36 +0000
Message-ID: <434691.rc2283004276@nixpkgs.nixlore.dev>
In-Reply-To: <434691.patch.5742f1cc4c01@nixpkgs.nixlore.dev>
References: <434691@nixpkgs.nixlore.dev> <434691.patch.5742f1cc4c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434691#discussion_r2283004276
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-macros/package.nix b/pkgs/by-name/ut/util-macros/package.nix
> @@ -1,44 +1,34 @@
> [...]
> -    hash = "sha256-msJp66JPZy19ezV05L5fMz0T8Ep3EjA7GCGypRrILo4=";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    group = "xorg";
> +    owner = "util";
> +    repo = "macros";
> +    tag = "util-macros-${finalAttrs.version}";
> +    hash = "sha256-COIWe7GMfbk76/QUIRsN5yvjd6MEarI0j0M+Xa0WoKQ=";

All of this by-and-large looks fine, but I'm a bit curious if this'll cause undue load on the upstream. If I'm not mistaken, we're [not pulling from the official mirrors](https://github.com/NixOS/nixpkgs/blob/8831c775964992063c232fab3ab5c39e189727a8/pkgs/build-support/fetchurl/mirrors.nix#L293-L297) and instead are hitting their forge directly  after making this change, right?
