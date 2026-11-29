From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datalad next unbreak
Date: Sun, 29 Nov 2026 18:53:31 +0000
Message-ID: <592601.rc4732697929@nixpkgs.nixlore.dev>
In-Reply-To: <592601.patch.fafa7ae2ef95@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev> <592601.patch.fafa7ae2ef95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601#discussion_r4732697929
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -25,18 +25,23 @@
> [...]
> +    hash = "sha256-uuLempOqrEVuDkb8Bzut+kjH27NdRK0vpXDoPZmcNsY=";
>    };
>  
>    env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.6.0";
>  
> +  # add "flaky" as marker, since `strict-markers` is enabled
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail "\"without_http_proxy\"," "\"without_http_proxy\",  \"flaky\","

This is a bit hard to follow. Suggest splitting this across two lines (trailing \ on the first line). Also consider using single quotes as your outside delimiters.
