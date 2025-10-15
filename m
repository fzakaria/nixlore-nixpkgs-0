From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-maven: use pname and version
Date: Wed, 15 Oct 2025 13:01:15 +0000
Message-ID: <452050.rc2432477342@nixpkgs.nixlore.dev>
In-Reply-To: <452050.patch.219db5a22476@nixpkgs.nixlore.dev>
References: <452050@nixpkgs.nixlore.dev> <452050.patch.219db5a22476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452050#discussion_r2432477342
X-GitHub-Login: SuperSandro2000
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

```suggestion
      name = "${pname}-${version}-maven-deps";
      inherit
        pname
        src
```
I am not sure if that would be more desired.
