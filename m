From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbang: migrate to pyproject; use tag and hash
Date: Sun, 14 Jun 2026 22:12:53 +0000
Message-ID: <530369.rc3410341218@nixpkgs.nixlore.dev>
In-Reply-To: <530369.rc3410335788@nixpkgs.nixlore.dev>
References: <530369@nixpkgs.nixlore.dev> <530369.rc3410335788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530369#discussion_r3410341218
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
> @@ -4,17 +4,19 @@
> [...]
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "nixbang";
>    version = "0.1.2";
> -  format = "setuptools";
> +  pyproject = true;
>    namePrefix = "";

I don't really see what's unusual. We are migrating the whole python ecosystem to this syntax. See  #515974

Edit : I just realised you might be talking about namePrefix. I wasn't the one who put it. I'll look into it
