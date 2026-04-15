From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: fix aarch64 by adding setuptools
Date: Wed, 15 Apr 2026 14:10:13 +0000
Message-ID: <510309.rc3087092479@nixpkgs.nixlore.dev>
In-Reply-To: <510309.patch.6529dfa3c68d@nixpkgs.nixlore.dev>
References: <510309@nixpkgs.nixlore.dev> <510309.patch.6529dfa3c68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510309#discussion_r3087092479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
> @@ -27,6 +27,10 @@ buildNpmPackage rec {
> [...]
>  
> +  build-system = with python3.pkgs; [
> +    setuptools
> +  ];
> +
>    # Fixes `semantic-release --version` output
>    postPatch = ''
>      substituteInPlace package.json --replace \

```suggestion
    substituteInPlace package.json --replace-fail \
```
