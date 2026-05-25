From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: RFC42 treatment
Date: Mon, 25 May 2026 11:20:02 +0000
Message-ID: <523955.rc3297825213@nixpkgs.nixlore.dev>
In-Reply-To: <523955.patch.ed25c2d39a43@nixpkgs.nixlore.dev>
References: <523955@nixpkgs.nixlore.dev> <523955.patch.ed25c2d39a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523955#discussion_r3297825213
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -22,7 +22,7 @@ let
>    configDir = pkgs.writeTextFile {
>      name = "kmscon-config";
>      destination = "/kmscon.conf";
> -    text = cfg.extraConfig;
> +    text = lib.generators.toKeyValue { } (lib.filterAttrsRecursive (_: v: v != null) cfg.config);

Some keys do not accept values. For example, you cannot use `libseat=false`; instead, use `no-libseat`.
