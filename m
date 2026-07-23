From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vigra: miscelaneous dependency and install path improvement
Date: Thu, 23 Jul 2026 13:37:23 +0000
Message-ID: <543907.rc3638530021@nixpkgs.nixlore.dev>
In-Reply-To: <543907.patch.d5d66ed201f2@nixpkgs.nixlore.dev>
References: <543907@nixpkgs.nixlore.dev> <543907.patch.d5d66ed201f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543907#discussion_r3638530021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
> @@ -68,6 +63,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postInstall = ''
> +    mkdir -p "$out/bin"
> +    # vigra builds vigra-config unconditionally,
> +    # but somehow won't install vigra-config without the presence of Python3 and NumPy at build time.
> +    # Let's install it manually as needed.
> +    if [[ ! -e "''$out/bin/vigra-config" ]] && [[ ! -e "''${!outputDev}/bin/vigra-config" ]]; then
> +      install -m755 bin/vigra-config "$out/bin/vigra-config"
> +    fi

I think we can drop the condition here entirely
