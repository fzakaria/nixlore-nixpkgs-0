From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: add support for DNS-SD configuration files
Date: Tue, 04 Nov 2025 02:33:39 +0000
Message-ID: <450842.rc2488433972@nixpkgs.nixlore.dev>
In-Reply-To: <450842.patch.b85b2a8ff206@nixpkgs.nixlore.dev>
References: <450842@nixpkgs.nixlore.dev> <450842.patch.b85b2a8ff206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450842#discussion_r2488433972
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -11,24 +11,56 @@ let
> [...]
> -    ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
> -    LLMNR=${cfg.llmnr}
> -    DNSSEC=${cfg.dnssec}
> -    DNSOverTLS=${cfg.dnsovertls}
> -    ${config.services.resolved.extraConfig}
> -  '';
> -
> +  format = pkgs.formats.systemd { };

@ElvishJerricco's [comment](https://github.com/NixOS/nixpkgs/pull/445089#discussion_r2480416283) probably applies here as well
