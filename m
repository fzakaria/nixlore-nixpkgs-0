From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/hister: rename to nixos/nogon
Date: Sun, 29 Nov 2026 10:02:45 +0000
Message-ID: <593627.rc4730932471@nixpkgs.nixlore.dev>
In-Reply-To: <593627.patch.e00841629aeb@nixpkgs.nixlore.dev>
References: <593627@nixpkgs.nixlore.dev> <593627.patch.e00841629aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593627#discussion_r4730932471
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

@Scrumplex

I check the `stateVersion`, so for people who setup `services.hister` before this PR is merged, they will have `stateVersion < 27.05` likely, which results in `dataDir` being the same `/var/lib/hister`.
