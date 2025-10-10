From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove usages of obsolete pie hardening flag
Date: Fri, 10 Oct 2025 20:04:40 +0000
Message-ID: <449771.rc2421973286@nixpkgs.nixlore.dev>
In-Reply-To: <449771.rc2421946151@nixpkgs.nixlore.dev>
References: <449771@nixpkgs.nixlore.dev> <449771.rc2421946151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449771#discussion_r2421973286
X-GitHub-Login: LunNova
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

Applied
