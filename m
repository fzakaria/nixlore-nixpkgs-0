From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 26 Aug 2026 22:27:00 +0000
Message-ID: <552103.rc3867205749@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3867205749
X-GitHub-Login: eliasp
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

Just a nitpick, but `post` implies it's `>0.16`, while the actual meaning of this variable refers to `>=0.16`.

Maybe use either `post0_15` or rename it to something like `atleast0_16` or `since0_16`?
