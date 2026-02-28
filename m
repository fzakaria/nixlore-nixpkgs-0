From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Sat, 28 Feb 2026 01:15:33 +0000
Message-ID: <494912.rc2866823821@nixpkgs.nixlore.dev>
In-Reply-To: <494912.rc2866810520@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev> <494912.rc2866810520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912#discussion_r2866823821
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

That would be very nice, technically not your responsibility, but would fit in here thematically. I'd appreciate.
