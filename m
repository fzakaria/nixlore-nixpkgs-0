From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pricehist: migrate to by-name
Date: Fri, 25 Jul 2025 14:23:00 +0000
Message-ID: <427757.rc2231225809@nixpkgs.nixlore.dev>
In-Reply-To: <427757.patch.bb704e81aa03@nixpkgs.nixlore.dev>
References: <427757@nixpkgs.nixlore.dev> <427757.patch.bb704e81aa03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427757#discussion_r2231225809
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
> @@ -1,30 +1,22 @@
> [...]
>      repo = "pricehist";
> -    rev = version;
> +    tag = version;
>      hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
>    };
>  
> -  propagatedBuildInputs = [
> +  dependencies = with python3Packages; [

I think `poetry-core` should probably in `build-system`, no idea why it is here
