From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 16 Jun 2026 01:31:37 +0000
Message-ID: <531798.rc3417584434@nixpkgs.nixlore.dev>
In-Reply-To: <531798.rc3417556270@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.rc3417556270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3417584434
X-GitHub-Login: dmitmel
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

Is that how it works in Nixpkgs? If the package is not available for the given platform, none of its attributes can be read? I'm pretty sure that `vscodium.src` is just an invocation of `fetchurl`.
