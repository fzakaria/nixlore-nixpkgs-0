From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Thu, 18 Sep 2025 02:31:44 +0000
Message-ID: <433154.rc2357352434@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2357352434
X-GitHub-Login: ElvishJerricco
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

Is `cp "$systemd/lib/systemd/systemd" $out/init` still valid with nixos-init?
