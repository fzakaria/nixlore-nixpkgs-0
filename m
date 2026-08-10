From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde: enable darwin for frameworks
Date: Mon, 10 Aug 2026 22:43:17 +0000
Message-ID: <550837.rc3753965970@nixpkgs.nixlore.dev>
In-Reply-To: <550837.patch.b9ee907b5df7@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev> <550837.patch.b9ee907b5df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837#discussion_r3753965970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kded/default.nix b/pkgs/kde/frameworks/kded/default.nix
> @@ -1,5 +1,9 @@
> [...]
> +{
> +  mkKdeDerivation,
> +  lib,
> +}:
>  mkKdeDerivation {
>    pname = "kded";
>    meta.mainProgram = "kded6";
> +  meta.badPlatforms = lib.platforms.darwin;

```suggestion
  meta = {
    mainProgram = "kded6";
    badPlatforms = lib.platforms.darwin;
  };
```
