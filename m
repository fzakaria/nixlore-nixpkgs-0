From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-nixos: 1.1.0 -> 2.0.0
Date: Wed, 07 Jan 2026 11:05:22 +0000
Message-ID: <477583.rc2668001412@nixpkgs.nixlore.dev>
In-Reply-To: <477583.patch.85e8fc1e2f65@nixpkgs.nixlore.dev>
References: <477583@nixpkgs.nixlore.dev> <477583.patch.85e8fc1e2f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477583#discussion_r2668001412
X-GitHub-Login: amadejkastelic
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

This is not a good approach. A better one would be to relax mcp in fastmcp derivation itself, since it is currently failing to build - #476673. I have opened a PR that bumps it, so we can wait for that to land before proceeding with this one: #477688
