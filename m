From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Thu, 12 Feb 2026 12:14:43 +0000
Message-ID: <478061.rc2798559910@nixpkgs.nixlore.dev>
In-Reply-To: <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r2798559910
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -160,34 +163,36 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    meta = {
>      broken =
> -      (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
> +        # test fails with "no valid Xyce executable found"
> +          (withMPI && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
> +      ;

`nixfmt` https://github.com/NixOS/nixpkgs/actions/runs/21943466246/job/63374979215?pr=478061
```suggestion
      # test fails with "no valid Xyce executable found"
      (withMPI && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);

```
