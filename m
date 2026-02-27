From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python!=3.13: new "missing dependencies" error on mulitple packages
Date: Fri, 27 Feb 2026 04:55:02 +0000
Message-ID: <494500.c3970773758@nixpkgs.nixlore.dev>
In-Reply-To: <494500@nixpkgs.nixlore.dev>
References: <494500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494500#issuecomment-3970773758
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused -- this example shows you building on Python 3.12 and failing. There's nothing magic about 3.13, so it's odd that you're fine in one version and not another.

A few notes about `python3Packages.devpi-ldap`:
1. It's compatible with any python > 3.9 https://github.com/devpi/devpi-ldap/blame/5846e66a9206079c16321bd0f65c565ebe32be5f/pyproject.toml#L30
2. `setuptools_changelog_shortener` was added to the build system eight months ago: https://github.com/devpi/devpi-ldap/blame/5846e66a9206079c16321bd0f65c565ebe32be5f/pyproject.toml#L4
3. However, `setuptools_changelog_shortener` isn't needed in the derivation. Have you tried building with (cd nixpkgs) `nix-build -A python3Packages.devpi-ldap`
4. It's not finding `devpi-server` in the dependency check. It's built using `buildPythonApplication`; I've always seen this done as 1) build `devpi-server` in `python3Packages.devpi-server` (namely, under `/pkgs/development/python-modules`) and then convert `buildPythonApplication` from a source build to referencing this library.

`devpi-ldap` builds on Python 3.12, 3.13, and 3.14. It's failing the dependecies check which you should be able to fix using point 4 above. (Or I can submit a PR for you if you would prefer, just let me know.)
