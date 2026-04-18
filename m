From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.smtml: 0.24.0 -> 0.25.0
Date: Sat, 18 Apr 2026 01:25:32 +0000
Message-ID: <510982.rc3104203648@nixpkgs.nixlore.dev>
In-Reply-To: <510982.patch.1f16653b873e@nixpkgs.nixlore.dev>
References: <510982@nixpkgs.nixlore.dev> <510982.patch.1f16653b873e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510982#discussion_r3104203648
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -30,19 +31,22 @@
> [...]
>    };
>  
>    minimalOCamlVersion = "4.14";
>  
>    nativeBuildInputs = [
>      menhir
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [

Following the spirit of https://github.com/NixOS/nixpkgs/pull/341407:

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
