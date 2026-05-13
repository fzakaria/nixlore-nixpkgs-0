From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Wed, 13 May 2026 11:24:03 +0000
Message-ID: <491453.rc3233744600@nixpkgs.nixlore.dev>
In-Reply-To: <491453.rc3134442951@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.rc3134442951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r3233744600
X-GitHub-Login: sheeeng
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

Thanks for the review. Replaced that line with [wrapProgram](https://nixos.org/manual/nixpkgs/unstable/#fun-wrapProgram) now.
