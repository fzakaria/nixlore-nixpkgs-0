From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sat, 30 May 2026 22:10:42 +0000
Message-ID: <506086.rc3329387791@nixpkgs.nixlore.dev>
In-Reply-To: <506086.rc3329095444@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.rc3329095444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3329387791
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -52,28 +54,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> -
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>    nativeCheckInputs = [ gtest ];
>    enableParallelChecking = false;
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;

This is minor and not super important, but if asked I'd say that while CI motivated you to make the change when splitting the package, it's still a separate change to the actual split. Switching to `__structuredAttrs` could come earlier in the commit series.

Switching to `__structuredAttrs` also has its own risks; e.g., sometimes it breaks things if parts of the buildscript were relying on space-separated lists instead of bash arrays.
