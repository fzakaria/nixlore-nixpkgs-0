From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modular-services: allow running as user-level systemd services
Date: Sat, 05 Dec 2026 21:38:57 +0000
Message-ID: <524517.rc4813467450@nixpkgs.nixlore.dev>
In-Reply-To: <524517.r6206158897@nixpkgs.nixlore.dev>
References: <524517@nixpkgs.nixlore.dev> <524517.r6206158897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524517#discussion_r4813467450
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/user/default.nix b/nixos/modules/system/service/systemd/user/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    pkgs.runCommand "user-services-${userName}" { preferLocalBuild = true; } ''
> +      ${lib.concatStringsSep "\n" (
> +        mapAttrsToList (dest: src: ''
> +          mkdir -p "$out/$(dirname "${dest}")"
> +          ln -s ${lib.escapeShellArg src} "$out/${dest}"
> +        '') (unitSymlinks // etcLinks)
> +      )}
> +    '';

It seems that these overlap with the system-wide services quite a bit.
May be worth refactoring the system one so that it's a reusable function, and then this would just be another caller of that.
Home Manager could become such a caller too, using a well-defined interface, largely avoiding the kind of breakage we encountered with that.
