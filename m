From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Thu, 18 Dec 2025 14:47:15 +0000
Message-ID: <471327.rc2631384696@nixpkgs.nixlore.dev>
In-Reply-To: <471327.rc2631198706@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev> <471327.rc2631198706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#discussion_r2631384696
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

It shouldn't need the net10 sdk to run, only the runtime, right?  In omnisharp-roslyn we dealt with this by wrapping the executable:

```
    executables = [ "OmniSharp" ];
```

That makes a wrapper which sets DOTNET_ROOT, but doesn't change the `dotnet` executable that will be found in $PATH, which I believe is what omnisharp-roslyn uses.

I'm not sure how roslyn-ls works exactly.  Maybe a different sort of wrapper would be required?
