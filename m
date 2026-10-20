From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 20 Oct 2026 23:27:51 +0000
Message-ID: <565775.rc4331416278@nixpkgs.nixlore.dev>
In-Reply-To: <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev> <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#discussion_r4331416278
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -224,12 +232,18 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-Qcm3ZmGCOYLZcskNjj7DYR85R4v07vYvvavrVOYL8vg=";
>      })
>    ]
> -  ++ lib.optionals atLeast25 [
> +  # JDK 27 already filters long make flags upstream.
> +  ++ lib.optionals (atLeast25 && !atLeast27) [

```suggestion
  ++ lib.optionals (between "25" "27") [
```
