From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sun, 05 Apr 2026 16:59:50 +0000
Message-ID: <501051.rc3037097899@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.517f5423acf1@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.517f5423acf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3037097899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-decorator-include/default.nix b/pkgs/development/python-modules/django-decorator-include/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "django-decorator-include";
> +    rev = "${version}";
> +    hash = "sha256-lW/QdM9IPOrCLPPXrx4waBUaYi1OkM5Vd2uH8PZdWbs=";
> +  };
> +in
> +buildPythonPackage {
> +  inherit pname version src;
> +  pyproject = true;

```suggestion
buildPythonPackage rec {
  pname = "django-decorator-include";
  version = "3.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "twidi";
    repo = "django-decorator-include";
    tag = "${version}";
    hash = "sha256-lW/QdM9IPOrCLPPXrx4waBUaYi1OkM5Vd2uH8PZdWbs=";
  };

```
or use finalAttrs
