From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img2pdf: replace gitea src with github
Date: Mon, 08 Dec 2025 09:03:24 +0000
Message-ID: <468264.rc2597691516@nixpkgs.nixlore.dev>
In-Reply-To: <468264.patch.592e7c5b2254@nixpkgs.nixlore.dev>
References: <468264@nixpkgs.nixlore.dev> <468264.patch.592e7c5b2254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468264#discussion_r2597691516
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
> @@ -25,11 +25,12 @@ buildPythonPackage rec {
> [...]
> -    domain = "gitlab.mister-muffin.de";
> +  # gitlab.mister-muffin.de produces a 500 error on 0.6.1
> +  # when upgrading, switch src attribute back to gitlab if fixed.
> +  src = fetchFromGitHub {
>      owner = "josch";
>      repo = "img2pdf";
> -    tag = version;
> +    rev = version;

```suggestion
    tag = version;
```
