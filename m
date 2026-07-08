From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: 6.5.0 -> 6.5.1
Date: Wed, 08 Jul 2026 20:22:38 +0000
Message-ID: <539399.rc3547017315@nixpkgs.nixlore.dev>
In-Reply-To: <539399.rc3542065703@nixpkgs.nixlore.dev>
References: <539399@nixpkgs.nixlore.dev> <539399.rc3542065703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539399#discussion_r3547017315
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
> @@ -31,15 +35,52 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      fi
> +
> +      sri_hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")
> +      update-source-version proton-vpn "$version" "$sri_hash" \
> +        --system=aarch64-darwin \
> +        --file=./pkgs/by-name/pr/proton-vpn/darwin.nix
> +    '';
> +  });

Mmh, looking at other sparkle based update scripts fetching metadata from the sparkle (apart from the version) is rather uncommon. I would prefer the shorter more common version.
