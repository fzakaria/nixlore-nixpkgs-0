From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Document possible choices for `nix.package`
Date: Fri, 30 Oct 2026 13:13:50 +0000
Message-ID: <580911.rc4423986059@nixpkgs.nixlore.dev>
In-Reply-To: <580911.patch.ff16d9db8e7a@nixpkgs.nixlore.dev>
References: <580911@nixpkgs.nixlore.dev> <580911.patch.ff16d9db8e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580911#discussion_r4423986059
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -169,6 +169,7 @@ in
>          defaultText = lib.literalExpression "pkgs.nix";
>          description = ''
>            This option specifies the Nix package instance to use throughout the system.
> +          This can be {var}`pkgs.nix`,  {var}`pkgs.nixStatic`, one of {var}`pkgs.nixVersions.<name>` or {var}`pkgs.lixPackageSets.<name>.lix`, or a custom package.

`pkgs.nix` etc. are examples, so perhaps give something like `pkgs.nixVersions.git` / `pkgs.nixStatic` / `pkgs.lixPackageSets.git.lix` in the example attr (`pkgs.nix` doesn't have to be specifically mentioned, since it's the default), and keep the description more general?

```suggestion
          This option specifies the Nix package to use throughout the system.
          It can be used to set specific versions or alternative implementations.
```

I think people are used to the idea of using `package` options to set versions, so they just need to know where to look, and `nixVersions` is probably the one people would want most often, I'm guessing.
