From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow-control: 0.5.0 -> 0.6.0
Date: Fri, 19 Dec 2025 05:44:38 +0000
Message-ID: <459090.rc2633703510@nixpkgs.nixlore.dev>
In-Reply-To: <459090.patch.c667e2d47ac6@nixpkgs.nixlore.dev>
References: <459090@nixpkgs.nixlore.dev> <459090.patch.c667e2d47ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459090#discussion_r2633703510
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-control/package.nix b/pkgs/by-name/fl/flow-control/package.nix
> @@ -2,30 +2,35 @@
> [...]
> -  zig_0_14,
> +  zig_0_15,
>    callPackage,
>  }:
>  
> +let
> +  zig_hook = zig_0_15.hook.overrideAttrs {
> +    zig_default_flags = "-Dcpu=baseline -Doptimize=ReleaseFast --color off";

Using `ReleaseFast` here but refer to `safe` and `ReleaseSafe`?

> I had to override the `zig.hook` as the build flag `-Dcpu=baseline` was not available when setting `--release=safe`.
> Instead we fall back to `-Doptimize=ReleaseSafe` for now.
