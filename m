From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Sat, 11 Oct 2025 21:08:13 +0000
Message-ID: <451074.rc2423133500@nixpkgs.nixlore.dev>
In-Reply-To: <451074.patch.a30c74876a10@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.patch.a30c74876a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2423133500
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -3,7 +3,7 @@
>    buildEnv,
>    makeWrapper,
>    lib,
> -  python311,
> +  python,

```suggestion
  python3,
```
Pinning python 3.11 is wrong, but we can't implicitly allow python 2 here. So lets make it an explicit python 3 i think. Though i guess then the inherit would need to be adjusted too...
