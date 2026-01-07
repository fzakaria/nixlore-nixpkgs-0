From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-nixos: 1.1.0 -> 2.0.0
Date: Wed, 07 Jan 2026 22:19:25 +0000
Message-ID: <477583.rc2670250863@nixpkgs.nixlore.dev>
In-Reply-To: <477583.rc2668001412@nixpkgs.nixlore.dev>
References: <477583@nixpkgs.nixlore.dev> <477583.rc2668001412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477583#discussion_r2670250863
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
> @@ -25,13 +25,14 @@ python3Packages.buildPythonApplication rec {
>  
>    dependencies = with python3Packages; [
>      beautifulsoup4
> -    fastmcp
> +    (fastmcp.overridePythonAttrs (old: {
> +      pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "mcp" ];
> +      doCheck = false; # Skip tests due to mcp version incompatibility
> +    }))

Thanks, I kinda figued that was not ideal.. i was not sure if I should have gone down the rabbit hole with the additional PRs without knowing fully how it impacts things :)

Thank you for bringing this into the official nix packages. ❤️  I will wait on the mentioned PRs and update
