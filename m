From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.7.0
Date: Tue, 01 Sep 2026 17:42:22 +0000
Message-ID: <556651.rc3906771989@nixpkgs.nixlore.dev>
In-Reply-To: <556651.patch.c27664ecd5ed@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev> <556651.patch.c27664ecd5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651#discussion_r3906771989
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
> @@ -9,19 +9,36 @@
> [...]
>      repo = "cosmic-app-library";
> -    tag = "epoch-${finalAttrs.version}";
> -    hash = "sha256-9Swwvo1yny2PWK9n6NqH8tC/lOYplhNJXiENrhl+++U=";
> +    tag = "epoch-${version}";
> +    hash = "sha256-g77/wMG0e8yMYLnwfOTupJlBOKKGYpsbRNxkjCsCfvY=";
> +  };
> +
> +  xdgen-generate = rustPlatform.buildRustPackage {

```suggestion
  xdgen-generate = pkgsBuildBuild.rustPlatform.buildRustPackage {
```

The problem this solves is cross compilation.
