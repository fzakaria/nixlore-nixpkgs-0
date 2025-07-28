From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 16:11:01 +0000
Message-ID: <428733.rc2237120588@nixpkgs.nixlore.dev>
In-Reply-To: <428733.rc2237077191@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.rc2237077191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2237120588
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
> @@ -19,6 +19,11 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-Fkr0oabFSkgUkqO3cqZANP3xUSD0uO2F8I/VEzkhvis=";
>    };
> 
> +  # We already package a newer version of fastmcp
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail "fastmcp>=2.8.0,<2.9" "fastmcp>=2.8.0"
> +  '';
> +

I have not, and I'm surprised I didn't see that list and didn't know about `pythonRelaxDeps `.
Thanks for pointing that out.
