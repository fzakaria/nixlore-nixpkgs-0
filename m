From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: fix cross-compilation shell completion
Date: Thu, 19 Feb 2026 16:43:01 +0000
Message-ID: <492134.rc2828919858@nixpkgs.nixlore.dev>
In-Reply-To: <492134.rc2828827971@nixpkgs.nixlore.dev>
References: <492134@nixpkgs.nixlore.dev> <492134.rc2828827971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492134#discussion_r2828919858
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubikey-manager/package.nix b/pkgs/by-name/yu/yubikey-manager/package.nix
> @@ -43,11 +45,19 @@ python3Packages.buildPythonPackage rec {
> [...]
> +      --fish <(_YKMAN_COMPLETE=fish_source "$out/bin/ykman")
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    installShellCompletion --cmd ykman \
> +      --bash <(PYTHONPATH= _YKMAN_COMPLETE=bash_source "${buildPackages.yubikey-manager}/bin/ykman") \
> +      --zsh  <(PYTHONPATH= _YKMAN_COMPLETE=zsh_source  "${buildPackages.yubikey-manager}/bin/ykman") \
> +      --fish <(PYTHONPATH= _YKMAN_COMPLETE=fish_source "${buildPackages.yubikey-manager}/bin/ykman")
>    '';

Makes sense; I'll make those changes hopefully this evening.
