From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 03:22:16 +0000
Message-ID: <482877.rc2780409068@nixpkgs.nixlore.dev>
In-Reply-To: <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780409068
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
> @@ -0,0 +1,217 @@
> [...]
> +        done
> +        find . -name "__pycache__" -type d -exec rm --recursive --force {} +
> +        find . -name "*.pyc" -delete
> +        cp --recursive sdk $out
> +      '';
> +in
> +dart.overrideAttrs (oldAttrs: {
> +  pname = "dart-source";

```suggestion
  pname = "dart";
```

Doesn't make sense to have `-source` in the name, we don't do that for other packages which have a prebuilt vs nix built package.
