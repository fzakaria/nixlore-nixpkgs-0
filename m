From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.vfblib: 0.10.4 -> 0.10.6
Date: Fri, 16 Jan 2026 16:38:36 +0000
Message-ID: <480654.rc2699211698@nixpkgs.nixlore.dev>
In-Reply-To: <480654.patch.1412fbc555cc@nixpkgs.nixlore.dev>
References: <480654@nixpkgs.nixlore.dev> <480654.patch.1412fbc555cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480654#discussion_r2699211698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
> @@ -16,16 +16,21 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-fAczRejHDe02iWMWXQzNHLmxRX5ApIPvUzsYnwqrKn8=";
> +    hash = "sha256-kPPRLs+i181stjoTjgi9XfxsQhx+VKGCggyfhy8o6Nw=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools-scm[toml]>=9.2.0" "setuptools-scm"

```suggestion
      --replace-fail "setuptools-scm[toml]>=9.2.0" "setuptools-scm[toml]"
```
or does this cause problems?
