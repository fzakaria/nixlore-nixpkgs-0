From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Wed, 18 Mar 2026 15:08:58 +0000
Message-ID: <491453.rc2954140742@nixpkgs.nixlore.dev>
In-Reply-To: <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r2954140742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    };
> +    aarch64-darwin = {
> +      url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-osx-arm64.zip";
> +      hash = "sha256-gEpIxioXcx4AXSuinWFM1D5BkVGOzIoGC/1plNyBFgU=";
> +    };
> +  };
> +  src = fetchzip {
> +    inherit (srcs.${stdenv.hostPlatform.system}) url hash;

We must do an or throw "unsupported system" here as otherwise we fail with an syntax error on other platforms.
