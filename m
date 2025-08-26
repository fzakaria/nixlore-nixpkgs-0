From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Tue, 26 Aug 2025 20:13:01 +0000
Message-ID: <436651.rc2302038814@nixpkgs.nixlore.dev>
In-Reply-To: <436651.rc2299120039@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.rc2299120039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2302038814
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -80,56 +96,74 @@ in
> [...]
> -          "AF_INET"
> -          "AF_INET6"
> -          "AF_NETLINK"
> +    systemd =
> +      let
> +        workDir =
> +          if (lib.strings.hasPrefix "file://" cfg.settings.HBOX_STORAGE_CONN_STRING) then
> +            lib.strings.replaceStrings [ "file://" ] [ "" ] cfg.settings.HBOX_STORAGE_CONN_STRING

I made a PR to your fork's branch at https://github.com/Swarsel/nixpkgs/pull/1 to outline what I'm thinking. Not required that you merge, just felt it illustrated my thoughts better.
