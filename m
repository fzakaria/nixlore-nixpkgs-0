From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/hister: rename to nixos/nogon
Date: Sun, 29 Nov 2026 10:36:01 +0000
Message-ID: <593627.rc4731033252@nixpkgs.nixlore.dev>
In-Reply-To: <593627.rc4730932471@nixpkgs.nixlore.dev>
References: <593627@nixpkgs.nixlore.dev> <593627.rc4730932471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593627#discussion_r4731033252
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nogon.nix b/nixos/modules/services/web-apps/nogon.nix
> @@ -6,57 +6,66 @@
> [...]
> +  useLegacyDefault = lib.versionOlder config.system.stateVersion "27.05";
> +  defaultName = if useLegacyDefault then "hister" else "nogon";
>  
>    yamlFormat = pkgs.formats.yaml { };
>  
> -  dataDir = if cfg.dataDir != null then cfg.dataDir else "/var/lib/hister";
> -  generatedConfig = yamlFormat.generate "hister-config.yml" cfg.settings;
> +  dataDir = if cfg.dataDir != null then cfg.dataDir else "/var/lib/${defaultName}";

As it stands this will break the setup of people who installed nixos in the last week after `stateVersion` was bumped to `27.05`, && if they have setup `services.hister` and used it.

I can't think of way to warn only them apart from the unstable breaking changes discourse. And I feel it is too much to expect future `nogon` versions to still support `/var/lib/hister` till `27.11`.
