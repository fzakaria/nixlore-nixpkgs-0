From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sun, 05 Oct 2025 23:57:12 +0000
Message-ID: <448763.rc2404733703@nixpkgs.nixlore.dev>
In-Reply-To: <448763.rc2404593771@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.rc2404593771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2404733703
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opengfw.nix b/nixos/modules/services/networking/opengfw.nix
> @@ -379,16 +379,17 @@ in
> [...]
> -
>          serviceConfig = rec {
> +          ExecStart =
> +            let
> +              args = lib.cli.toGNUCommandLineShell { } {
> +                f = cfg.logFormat;
> +                l = cfg.logLevel;
> +                p = cfg.pcapReplay;

Yes
