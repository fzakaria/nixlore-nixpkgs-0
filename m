From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Mon, 22 Sep 2025 21:46:50 +0000
Message-ID: <433154.rc2370376014@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2357352434@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2357352434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2370376014
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -14,12 +14,15 @@ let
> [...]
>            # will resolve the symlink and we end up with a path that doesn't point to a
>            # system closure.
>            cp "$systemd/lib/systemd/systemd" $out/init
> +
> +          ${lib.optionalString (!config.system.nixos-init.enable) ''
> +            cp ${config.system.build.bootStage2} $out/prepare-root
> +            substituteInPlace $out/prepare-root --subst-var-by systemConfig $out
> +          ''}

Yes, we still systemd as init even when we use nixos-init. nixos-init only replaces prepare-root (i.e. stage-2-init.sh).
