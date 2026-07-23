From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vigra: miscelaneous dependency and install path improvement
Date: Thu, 23 Jul 2026 13:40:55 +0000
Message-ID: <543907.rc3638554729@nixpkgs.nixlore.dev>
In-Reply-To: <543907.patch.d5d66ed201f2@nixpkgs.nixlore.dev>
References: <543907@nixpkgs.nixlore.dev> <543907.patch.d5d66ed201f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543907#discussion_r3638554729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
> @@ -76,9 +77,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # Take this opportunity to test vigra-config
> +      versionCheckProgram=$vigraConfigInstallPath
> +      versionCheckProgramArg=--version
> +    else
> +      versionCheckProgram=$(command -v cat)
> +      versionCheckProgramArg=$vigraConfigInstallPath
> +    fi
> +  '';

This should use a proper nix condition and I don't think this is the right way to approach this.
