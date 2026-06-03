From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 10:05:56 +0000
Message-ID: <514575.rc3347580757@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3347340028@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3347340028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347580757
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
> @@ -27,7 +27,10 @@ let
>  
>      sourceRoot = "${src.name}/frontend";
>  
> -    nativeBuildInputs = [ pnpm_10 ];
> +    nativeBuildInputs = [
> +      pnpm_10
> +      nodejs_24
> +    ];

Without it, I'm getting the following error on aarch64-darwin

```
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
/nix/store/32ci8m3y91ffnkbmy910cpmiwh8127vh-npm-build-hook/nix-support/setup-hook: line 3: 89723 Abort trap: 6              npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"

ERROR: `npm run build [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
```
