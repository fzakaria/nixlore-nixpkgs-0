From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adbutils: init at 2.12.0
Date: Fri, 29 May 2026 20:10:38 +0000
Message-ID: <525635.rc3326683334@nixpkgs.nixlore.dev>
In-Reply-To: <525635.patch.9f49d219bfcd@nixpkgs.nixlore.dev>
References: <525635@nixpkgs.nixlore.dev> <525635.patch.9f49d219bfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525635#discussion_r3326683334
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adbutils/default.nix b/pkgs/development/python-modules/adbutils/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "2.12.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    version = finalAttrs.version;
> +    pname = finalAttrs.pname;
> +    hash = "sha256-NlOo85c1YgvEWxXuLnoA5QLJ8aJZRS4fsru6PqWdDmg=";
> +  };

If possible fetching from github is preferred, just to not depend on pypi
```suggestion
  src = fetchFromGithub {
    owner = "openatx";
    repo = "adbutils";
    tag = finalAttrs.version;
    hash = "sha256-zJz4fBekKOUeqBBfBPgGnHXVEKddelqReAQ2CEblObs=";
  };
```
