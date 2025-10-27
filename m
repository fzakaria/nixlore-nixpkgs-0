From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-maven: use pname and version
Date: Mon, 27 Oct 2025 05:41:13 +0000
Message-ID: <452050.rc2464480720@nixpkgs.nixlore.dev>
In-Reply-To: <452050.rc2432477342@nixpkgs.nixlore.dev>
References: <452050@nixpkgs.nixlore.dev> <452050.rc2432477342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452050#discussion_r2464480720
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -36,8 +36,13 @@ let
>  
>    fetchedMavenDeps = stdenv.mkDerivation (
>      {
> -      name = "${pname}-${version}-maven-deps";
> -      inherit src sourceRoot patches;
> +      pname = "${pname}-maven-deps";
> +      inherit
> +        src

Feel like,
```
pname = "maven-deps-${pname}";
```
would make more sense. (And the version is added at the end). You know, bigger to smaller, like ISO 8601 date format. :)
