From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 22 Mar 2026 02:02:15 +0000
Message-ID: <502031.rc2970668831@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r2970668831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -8,45 +8,72 @@
> [...]
> -      --replace-fail 'pydantic = "1.10.7"' 'pydantic = "*"' \
> -      --replace-fail 'typer = { extras = ["all"], version = "^0.7.0" }' 'typer = { extras = ["all"], version = "*" }'
> +      --replace-warn '1.8.2-dev' '${version}'
>    '';
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> -    aiostream
> +  pythonRelaxDeps = [

This lists basically everything. Why not
```suggestion
  pythonRelaxDeps = true;
```
?
