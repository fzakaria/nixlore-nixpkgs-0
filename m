From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Mon, 25 Aug 2025 12:35:46 +0000
Message-ID: <434957.rc2297985048@nixpkgs.nixlore.dev>
In-Reply-To: <434957.r3151247749@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.r3151247749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2297985048
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -121,6 +121,30 @@ let
>      extraSetupCommands = extraPackageConfigSetup;
>    };
>  
> +  packageGraph = pub2nix.generatePackageGraph {
> +    name =
> +      if (args.pname != null && args.version != null) then "${args.pname}-${args.version}" else null;

```suggestion
    name = if args.pname != null then "${args.pname}-${args.version}" else null;
```
To my understanding, the missing version case is already handled by `mkDerivation` itself.
```console
$ nix-instantiate -E '(import <nixpkgs> { }).flutter.buildFlutterApplication { pname = "example"; src = null; }'
error: derivation name missing
```
