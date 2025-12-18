From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Thu, 18 Dec 2025 19:49:11 +0000
Message-ID: <471327.rc2632432012@nixpkgs.nixlore.dev>
In-Reply-To: <471327.rc2631198706@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev> <471327.rc2631198706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#discussion_r2632432012
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -151,7 +133,6 @@ buildDotnetModule (finalAttrs: rec {
>        in
>        {
>          # Make sure we can run with any supported SDK version, as well as without
> -        with-net9-sdk = with-sdk dotnetCorePackages.sdk_9_0;

> after that, I substitute my fake binary in the wrapper script with a direct DLL launch that bypasses DOTNET_ROOT and uses the exact dotnet-runtime as specified in the derivation, so I get something like this:

Yeah, cool, that's what I was thinking of for a custom wrapper.

Just to double check, it definitely needs the `useDotnetFromEnv` wrapper to work?  Like it's not capable of finding it based on `dotnet` in $PATH?
