From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Fri, 15 May 2026 23:08:46 +0000
Message-ID: <510339.rc3251435035@nixpkgs.nixlore.dev>
In-Reply-To: <510339.rc3251425059@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev> <510339.rc3251425059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339#discussion_r3251435035
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -118,8 +119,40 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      --replace-fail \
> +        'import inspect''\nimport json' \
> +        'import inspect''\nimport json''\nimport os' \
> +      --replace-fail \
> +        'StdioMCPServer(command="python", args=[str(script_path)])' \
> +        'StdioMCPServer(command="python", args=[str(script_path)], env={"PYTHONPATH": os.environ.get("PYTHONPATH", "")})'
> +  '';
> +

Either just disable them or user a proper patch I guess.
