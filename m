From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: patch to build with .NET 8 (from EOL .NET 6)
Date: Fri, 20 Feb 2026 00:39:48 +0000
Message-ID: <490249.rc2830819857@nixpkgs.nixlore.dev>
In-Reply-To: <490249.rc2829986787@nixpkgs.nixlore.dev>
References: <490249@nixpkgs.nixlore.dev> <490249.rc2829986787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490249#discussion_r2830819857
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
> @@ -35,6 +35,12 @@ buildDotnetModule {
> 
>    nugetDeps = engine.deps;
> 
> +  # Retarget from net6.0 to net8.0 (net6.0 is EOL)
> +  postPatch = ''
> +    substituteInPlace Directory.Build.props \
> +      --replace-fail ">net6.0<" ">net8.0<"

I tried this locally and it doesn't work. `dotnetFlags` does get passed to both restore and build, but `dotnet restore` still writes `project.assets.json` with the target framework from the actual project files (via `Directory.Build.props`), not from the `-p:` override. So build fails with `NETSDK1005` because the assets file has no `net8.0` target.

The source patch is the only way I found to get all phases to agree on the framework.
