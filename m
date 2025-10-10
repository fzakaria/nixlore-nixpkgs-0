From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove usages of obsolete pie hardening flag
Date: Fri, 10 Oct 2025 19:52:48 +0000
Message-ID: <449771.rc2421946151@nixpkgs.nixlore.dev>
In-Reply-To: <449771.patch.4a6e2ebd8a50@nixpkgs.nixlore.dev>
References: <449771@nixpkgs.nixlore.dev> <449771.patch.4a6e2ebd8a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449771#discussion_r2421946151
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -637,7 +636,9 @@ let
>                else
>                  null
>              } =
> -              builtins.concatStringsSep " " enabledHardeningOptions;
> +              lib.warnIf (builtins.elem "pie" (hardeningEnable ++ hardeningDisable))

Micro-optimization here would be to use `||` instead of `++` so that a new list wouldn't be concatenated together.
