From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {klayout, python3Packages.klayout, python3Packages.kfactory, python3Packages.gdsfactory}: update
Date: Sat, 28 Mar 2026 12:46:34 +0000
Message-ID: <504362.rc3004795263@nixpkgs.nixlore.dev>
In-Reply-To: <504362.patch.36b76a15a876@nixpkgs.nixlore.dev>
References: <504362@nixpkgs.nixlore.dev> <504362.patch.36b76a15a876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504362#discussion_r3004795263
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
> @@ -17,14 +17,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "KLayout";
>      repo = "klayout";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-WigRictn6CxOPId2YitlEm43vEw+dSRWdoareD9HtMc=";
> +    hash = "sha256-W8ry1+wxVOUxg4hXMd0OpcaWcVr6wUBC3eGgDney2Xc=";
>    };

```suggestion
pyproject = true;

inherit (klayout) version src;
```

And change `pkgs/top-level/python-packages.nix` accordingly:
```
klayout = callPackages ../development/python-modules/klayout { inherit (pkgs) klayout; };
