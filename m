From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pywal16: fix missing imagemagick dependency
Date: Thu, 04 Dec 2025 08:44:14 +0000
Message-ID: <467773.rc2588092776@nixpkgs.nixlore.dev>
In-Reply-To: <467773@nixpkgs.nixlore.dev>
References: <467773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467773#discussion_r2588092776
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
> @@ -23,6 +23,8 @@ python3.pkgs.buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  propagatedBuildInputs = [ imagemagick ];
> +

I suggest adding this to:

```
makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ imagemagick ]}" ];
```
