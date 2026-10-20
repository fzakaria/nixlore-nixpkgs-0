From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 20 Oct 2026 23:28:26 +0000
Message-ID: <565775.rc4331419778@nixpkgs.nixlore.dev>
In-Reply-To: <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev> <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#discussion_r4331419778
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -614,13 +628,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        "aarch64-linux"
>      ]
> -    ++ lib.optionals atLeast11 [
> +    # The Temurin 26 bootstrap is only available for 64-bit platforms.
> +    ++ lib.optionals (!atLeast27) [
> +      "i686-linux"
> +    ]
> +    ++ lib.optionals (atLeast11 && !atLeast27) [

```suggestion
    ++ lib.optionals (between "11" "27") [
```
