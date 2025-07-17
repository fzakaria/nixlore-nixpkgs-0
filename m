From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: 0.29.3 -> 0.29.7
Date: Thu, 17 Jul 2025 14:41:38 +0000
Message-ID: <426026.rc2213548488@nixpkgs.nixlore.dev>
In-Reply-To: <426026.rc2213401122@nixpkgs.nixlore.dev>
References: <426026@nixpkgs.nixlore.dev> <426026.rc2213401122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426026#discussion_r2213548488
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
> @@ -1,23 +1,23 @@
>  {
>    lib,
>    stdenv,
> -  buildGoModule,
> +  buildGo125Module,

Sorry, misread 1.24.5 as 1.25

Looks like others are being bit by aggressive bumping of go directive.

https://github.com/chainguard-dev/apko/issues/1454
https://github.com/chainguard-dev/sdk/issues/147

I agree that forcing an exact version of go for itself and any other dependent go projects is an incorrect usage of the go directive. Realistically `1.24.5` isn't the "minimum version of Go required to use this module"[^1], and the argument about latest having security patches doesn't apply since `n-1` release (`1.23`) still gets security fixes[^2].

[^1]: https://go.dev/doc/modules/gomod-ref#go-notes
[^2]: https://endoflife.date/go

---

I don't mind waiting but I've also pushed a patch that lets us build with `1.24.1+` by loosening the go directive and replacing the `chainguard.dev/sdk` dep.
There doesn't appear to be any blocking changes but with this change it does require a bit more testing if we did want to merge it.
https://github.com/chainguard-dev/sdk/compare/v0.1.34...v0.1.37

Happy to hold off for 1.24.5 or test + merge this. I'll draft for now to be safe.
