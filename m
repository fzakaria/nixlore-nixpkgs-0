From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: set greeter user home to a writable state dir
Date: Sat, 14 Nov 2026 06:09:50 +0000
Message-ID: <531211.rc4571861692@nixpkgs.nixlore.dev>
In-Reply-To: <531211.rc4569803735@nixpkgs.nixlore.dev>
References: <531211@nixpkgs.nixlore.dev> <531211.rc4569803735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531211#discussion_r4571861692
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
> @@ -7,7 +7,13 @@
>  let
>    cfg = config.services.displayManager.regreet;
>    settingsFormat = pkgs.formats.toml { };
> -  user = config.services.greetd.settings.default_session.user;
> +  userName = config.services.greetd.settings.default_session.user;
> +  user = config.users.users.${userName} or { };
> +  dataDir =
> +    if lib.versionAtLeast (cfg.package.version) "0.2.0" then

Sure, but a user might use another one. And since it's a simple `if-else` I suggest we better keep it.
