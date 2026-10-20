From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 20 Oct 2026 23:29:29 +0000
Message-ID: <565775.rc4331426324@nixpkgs.nixlore.dev>
In-Reply-To: <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev> <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#discussion_r4331426324
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -171,7 +178,8 @@ stdenv.mkDerivation (finalAttrs: {
>          ./8/patches/currency-date-range-jdk8.patch
>      )
>    ]
> -  ++ lib.optionals atLeast11 [
> +  # Not needed for the images target; do not carry this patch forward to JDK 27.
> +  ++ lib.optionals (atLeast11 && !atLeast27) [

```suggestion
  ++ lib.optionals (between "11" "27") [
```
