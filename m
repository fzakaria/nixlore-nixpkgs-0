From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 13:12:05 +0000
Message-ID: <506150.rc3069502140@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069502140
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "MATLAB Package Manager";
> +      homepage = "https://www.mathworks.com/products/mpm.html";
> +      license = lib.licenses.unfree;
> +      maintainers = with lib.maintainers; [ djmaxus ];
> +      platforms = lib.attrNames finalAttrs.passthru.supportedPlatforms;

referenced `finalAttrs`.

Initially, I was thinking about making this value fixed.
However, it seems that an overridden package is another package after all, so it might still reflect whatever is supported after an override.

For example, previous MPM versions supported `x86_64-darwin`. I guess the current state of the package allows an override to install those versions without the "unsupported platform" warning?
