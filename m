From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 23 May 2026 09:05:35 +0000
Message-ID: <483360.rc3292501443@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.4e61bbd7ff8f@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.4e61bbd7ff8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r3292501443
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
> @@ -5,6 +5,7 @@
>  
>  lib.mapAttrs (name: scheduler: callPackage scheduler { }) {
>    cscheds = import ./scx_cscheds.nix;
> -  rustscheds = import ./scx_rustscheds.nix;
>    full = import ./scx_full.nix;
> +  loader = import ./scx_loader.nix;

I don't think `scx-loader` belongs in the `scx` scope.
It's not a scheduler and is developed independently.
Also, if it were correct, shouldn't `scx.full` include it?
