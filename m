From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 15 Apr 2026 09:50:51 +0000
Message-ID: <506150.rc3085550699@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3085550699
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    install -D "$src" "$out"/bin/mpm
> +    runHook postInstall
> +  '';
> +
> +  # NOTE: disable on non-NixOS Linux (e.g., Ubuntu) with `.overrideAttrs`
> +  # or use `pkgs.mpm` instead
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

I run `versionCheckHook` by default.

- works just fine on macOS
- stops the build on NixOS.
  If disabled, the build succeeds, but the binary won't work.
- stops the build on Ubuntu.
  If disabled, the build succeeds, and the binary works.

Seems to be sending the right signal to users on both Darwin/Linux
- Use as is on Darwin
- Prefer `pkgs.mpm` on Linux or use as is with dynamic dependencies provided from outside of the Nix ecosystem

see `nixpkgs-review` reports below for more details
