From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 30 Aug 2026 16:35:47 +0000
Message-ID: <552103.rc3889918447@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc3867205749@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc3867205749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3889918447
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -6,8 +6,11 @@
>  }:
>  let
>    cfg = config.services.stalwart;
> -  configFormat = pkgs.formats.toml { };
> -  configFile = configFormat.generate "stalwart.toml" cfg.settings;
> +
> +  post0_16 = lib.versionAtLeast cfg.package.version "0.16";

yes, thank you!
