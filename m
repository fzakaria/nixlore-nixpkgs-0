From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] util-macros: refactor
Date: Mon, 18 Aug 2025 18:00:31 +0000
Message-ID: <434691.rc2283091078@nixpkgs.nixlore.dev>
In-Reply-To: <434691.rc2283004276@nixpkgs.nixlore.dev>
References: <434691@nixpkgs.nixlore.dev> <434691.rc2283004276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434691#discussion_r2283091078
X-GitHub-Login: jopejoe1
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

This should only be needed tobe downloaded by hydra once per version after that it should be pulled from our cache.
