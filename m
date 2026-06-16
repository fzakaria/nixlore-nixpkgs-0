From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 16 Jun 2026 01:35:20 +0000
Message-ID: <531798.rc3417594722@nixpkgs.nixlore.dev>
In-Reply-To: <531798.rc3417556270@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.rc3417556270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3417594722
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,82 @@
> [...]
> +          grep -q '"capabilities"' <<< "$response"
> +        done
> +
> +        touch $out
> +      '';
> 
>    meta = {
> +    inherit (vscodium.meta) license platforms;

I believe this is the correct approach to setting platforms. Might be wrong!

Either way, it would fail to fetch vscodium on exotic platforms that aren't listed here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscodium.nix#L15-L24
