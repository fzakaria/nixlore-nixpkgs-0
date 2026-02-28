From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Sat, 28 Feb 2026 01:04:39 +0000
Message-ID: <494912.rc2866810520@nixpkgs.nixlore.dev>
In-Reply-To: <494912.patch.c6a270fcbcb8@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev> <494912.patch.c6a270fcbcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912#discussion_r2866810520
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -20,37 +22,40 @@ buildPythonPackage (finalAttrs: {
> [...]
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"setuptools_changelog_shortener",' ""
> +    substituteInPlace tox.ini \
> +      --replace-fail 'addopts = --cov-report=term --cov-report=html' ""
> +  '';

Should be done for `devpi-common` https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/devpi-common/default.nix#L45 (and L31), too. Common also has the wrong update script, should be the same as server except with the "server" prefix.
