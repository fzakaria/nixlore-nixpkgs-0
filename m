From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Mon, 18 May 2026 16:09:16 +0000
Message-ID: <521373.rc3260367122@nixpkgs.nixlore.dev>
In-Reply-To: <521373.patch.95dd19e324a1@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev> <521373.patch.95dd19e324a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3260367122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mako/default.nix b/pkgs/development/python-modules/mako/default.nix
> @@ -20,19 +20,19 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "sqlalchemy";
>      repo = "mako";
> -    tag = "rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
> -    hash = "sha256-lxGlYyKbrDpr2LHcsqTow+s2l8+g+63M5j8xJt++tGo=";
> +    tag = "rel_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";

```suggestion
    tag = "rel_${lib.replaceString "." "_" finalAttrs.version}";
```
nit
