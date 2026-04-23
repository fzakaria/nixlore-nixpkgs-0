From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Thu, 23 Apr 2026 23:05:44 +0000
Message-ID: <491453.rc3134442951@nixpkgs.nixlore.dev>
In-Reply-To: <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r3134442951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    install -d $out/bin $out/share/azure-mcp
> +
> +    # Install the binary and supporting files.
> +    cp -r ./* $out/share/azure-mcp/
> +    chmod +x $out/share/azure-mcp/azmcp
> +
> +    # Add azure-cli wrapper to PATH environment variable.
> +    makeWrapper $out/share/azure-mcp/azmcp $out/bin/azure-mcp \

Why not place the binary at $out/bin/azure-mcp and use wrapProgram?
