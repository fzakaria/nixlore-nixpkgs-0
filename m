From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Wed, 15 Jul 2026 04:53:14 +0000
Message-ID: <536538.rc3584548069@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3559427986@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3559427986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3584548069
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -10,111 +9,68 @@ let
> [...]
>  
>    config = {
> +    services.journald.settings.Journal = {
> +      # create-log-dirs = false in our systemd build means /var/log/journal is
> +      # absent, so systemd's "auto" default is volatile. Keep it persistent.
> +      Storage = lib.mkDefault "persistent";
> +      # "keep" isn't systemd's default since v258, so set it explicitly.
> +      Audit = lib.mkDefault "keep";

I've left `Audit` as a freeform setting and used `mkOptionDefault` for the `keep` default. That also lets downstream `mkDefault` overrides work as before. I made the same change for rsyslog and syslog-ng forwarding.
