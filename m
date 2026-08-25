From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 25 Aug 2026 05:22:58 +0000
Message-ID: <536538.rc3849798820@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3585325043@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3585325043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3849798820
X-GitHub-Login: JamieMagee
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

`mkDefault false` is intentional here. The rsyslog module uses `ForwardToSyslog = mkOptionDefault true`, so this test checks that a downstream module default can still override it. A plain `false` would not catch a regression where the module used `mkDefault true`. I added a comment make it clearer.
