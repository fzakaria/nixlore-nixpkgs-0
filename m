From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: propagate default npmPruneFlags
Date: Sun, 29 Nov 2026 18:44:02 +0000
Message-ID: <560838.rc4732661888@nixpkgs.nixlore.dev>
In-Reply-To: <560838.patch.9bf7f777b4bd@nixpkgs.nixlore.dev>
References: <560838@nixpkgs.nixlore.dev> <560838.patch.9bf7f777b4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560838#discussion_r4732661888
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -87,7 +87,7 @@ lib.extendMkDerivation {
>        };
>      in
>      {
> -      inherit npmDeps npmBuildScript;
> +      inherit npmDeps npmBuildScript npmPruneFlags;

`inherit` takes the default from the original arguments, which `overrideAttrs` doesn't change. So overriding `npmInstallFlags` from `[ "--a" ]` to `[ "--b" ]` via `overrideAttrs` still prunes with `--a`. Reading from `finalAttrs` fixes that.

```suggestion
      inherit npmDeps npmBuildScript;
      npmPruneFlags = args.npmPruneFlags or finalAttrs.npmInstallFlags or [ ];
```
