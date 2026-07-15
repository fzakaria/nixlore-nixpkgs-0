From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Wed, 15 Jul 2026 07:33:23 +0000
Message-ID: <536538.rc3585325043@nixpkgs.nixlore.dev>
In-Reply-To: <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3585325043
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
> @@ -13,10 +13,10 @@ with pkgs.lib;
> [...]
>  
>      nodes.machine =
> -      { config, pkgs, ... }:
> +      { lib, ... }:
>        {
>          services.rsyslogd.enable = true;
> -        services.journald.forwardToSyslog = false;
> +        services.journald.settings.Journal.ForwardToSyslog = lib.mkDefault false;

Why is `lib.mkDefault` used here?
