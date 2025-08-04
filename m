From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setuptools-git-versioning: fix package version
Date: Mon, 04 Aug 2025 12:53:25 +0000
Message-ID: <430881.rc2251398862@nixpkgs.nixlore.dev>
In-Reply-To: <430881.patch.d606980e6118@nixpkgs.nixlore.dev>
References: <430881@nixpkgs.nixlore.dev> <430881.patch.d606980e6118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430881#discussion_r2251398862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
> @@ -26,6 +26,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  postPatch = ''
> +    # Because the .git dir is missing, it falls back to using version 0.0.1
> +    # Instead we use the version specified in the derivation
> +    substituteInPlace setup.py --replace-fail \
> +      'version=version_from_git(root=here, dev_template="{tag}.post{ccount}")' \
> +      "version='$version'"

```suggestion
      "version='${version}'"
```
that should be more stable
