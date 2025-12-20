From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arviz: 0.22.0 -> 0.23.0
Date: Sat, 20 Dec 2025 09:49:50 +0000
Message-ID: <471077.rc2636975640@nixpkgs.nixlore.dev>
In-Reply-To: <471077.rc2636754450@nixpkgs.nixlore.dev>
References: <471077@nixpkgs.nixlore.dev> <471077.rc2636754450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471077#discussion_r2636975640
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/corner/default.nix b/pkgs/development/python-modules/corner/default.nix
> @@ -37,6 +40,13 @@ buildPythonPackage rec {
>      hash = "sha256-gK2yylteI3VLVJ0p7NB7bR7cirCo2BvFKnYIH3kfyh4=";
>    };
>  
> +  nativeBuildInputs = [
> +    # Arviz wants to write a stamp file to the homedir at import time.

Well, it is indeed `arviz` which, when imported, tries to write to `$HOME`.
As `corner` imports `arviz`, we get the issue in `corner` too.
I'll update the comment to make that clearer.
