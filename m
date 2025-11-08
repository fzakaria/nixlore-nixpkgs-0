From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ssdpy: mark as broken on Darwin
Date: Sat, 08 Nov 2025 19:48:02 +0000
Message-ID: <459314.rc2507092402@nixpkgs.nixlore.dev>
In-Reply-To: <459314.patch.b219e71abf3b@nixpkgs.nixlore.dev>
References: <459314@nixpkgs.nixlore.dev> <459314.patch.b219e71abf3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459314#discussion_r2507092402
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
> @@ -39,11 +39,12 @@ buildPythonPackage rec {
> [...]
>      changelog = "https://github.com/MoshiBin/ssdpy/releases/tag/${version}";
>      description = "Lightweight, compatible SSDP library for Python";
>      homepage = "https://github.com/MoshiBin/ssdpy";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ mjm ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ mjm ];
> +    broken = lib.platforms.darwin;

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```
