From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: add dontPublish flag
Date: Tue, 25 Nov 2025 01:02:29 +0000
Message-ID: <464749.rc2558170533@nixpkgs.nixlore.dev>
In-Reply-To: <464749.rc2558108414@nixpkgs.nixlore.dev>
References: <464749@nixpkgs.nixlore.dev> <464749.rc2558108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464749#discussion_r2558170533
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -38,6 +38,7 @@ let
>        # Unfortunately, dotnet has no method for doing this automatically.
>        # If unset, all executables in the projects root will get installed. This may cause bloat!
>        executables ? null,
> +      dontPublish ? false,

I find most things default to false, so we have `dontBuild`, `dontUnpack`, etc, but `separateDebugInfo ? false`.

I think in most cases that's because they are only shell variables and not defaulted in nix, whereas this one is handled in buildDotnetModule.  We'd probably still want the shell variable to be `dontPublish`, for cases where the dotnet hook is used without buildDotnetModule.
