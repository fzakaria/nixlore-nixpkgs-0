From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 15 Apr 2026 09:46:34 +0000
Message-ID: <506150.rc3085526602@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3085526602
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  src =
> +    let
> +      inherit (stdenvNoCC.hostPlatform) system;
> +      source =
> +        finalAttrs.passthru.supportedPlatforms.${system}
> +          or (throw "Platform ${system} is not supported by mpm");
> +    in

made this `let in` more easily readable by moving `source` (reused twice) one level up
