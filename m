From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Thu, 18 Dec 2025 14:40:14 +0000
Message-ID: <471327.rc2631359618@nixpkgs.nixlore.dev>
In-Reply-To: <471327.rc2631198706@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev> <471327.rc2631198706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#discussion_r2631359618
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -151,7 +133,6 @@ buildDotnetModule (finalAttrs: rec {
>        in
>        {
>          # Make sure we can run with any supported SDK version, as well as without
> -        with-net9-sdk = with-sdk dotnetCorePackages.sdk_9_0;

good question, one that I struggle with as well.

Because the LanguageServer project now targets `net10.0`, we cannot run this compiled DLL using `net9.0`. We will get an error like "requires dotnet 10, found only dotnet 9, pls install dotnet 10".

AFAIK, the solution is to have two SDKs. For instance, non-Nix users would have .NET 10 installed globally, while Nix users would use `combinePackages`. Both would result in having a `dotnet` executable that sees both SDKs, 10 and 9.

Earlier I had an idea to force TargetFramework to be `net8.0` (oldest supported), and that way this would be runnable on all projects using supported SDK. But I'm really not sure if this is the way to go. What do you think?

I'm not sure how C# Dev Kit for VSCode solves that because I don't use VSCode, but they're the main 'user' of Roslyn LS, and it must work on older SDKs for sure.
