From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/resolved: RFC42 style settings
Date: Sat, 04 Oct 2025 07:08:07 +0000
Message-ID: <445089.rc2403822243@nixpkgs.nixlore.dev>
In-Reply-To: <445089.patch.3caa04962917@nixpkgs.nixlore.dev>
References: <445089@nixpkgs.nixlore.dev> <445089.patch.3caa04962917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445089#discussion_r2403822243
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -11,24 +11,38 @@ let
> [...]
> -    ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
> -    LLMNR=${cfg.llmnr}
> -    DNSSEC=${cfg.dnssec}
> -    DNSOverTLS=${cfg.dnsovertls}
> -    ${config.services.resolved.extraConfig}
> -  '';
> -
> +  format = pkgs.formats.systemd;

xref #448460
