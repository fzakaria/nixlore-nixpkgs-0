From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 13:07:08 +0000
Message-ID: <506150.rc3069496558@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069496558
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    buildFHSEnv {
> +      inherit (deriv) pname version meta;
> +      targetPkgs = _: [
> +        pam
> +        zlib
> +      ];
> +      runScript = lib.getExe deriv;
> +    };

Worked around the fact that `buildFHSEnv` does not support `overrideAttrs`. This function is added to the package's `passthru.lib`, so the wrapping can be called manually after overriding an unwrapped package.

UPD: I'm already calling `.overrideAttrs` on a wrapped derivation to pass `versionCheckHook`. So, I'm no longer sure that the issue exists since the overrides work just fine.
