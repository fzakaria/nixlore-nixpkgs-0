From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Sat, 14 Mar 2026 21:38:32 +0000
Message-ID: <499866.rc2935860487@nixpkgs.nixlore.dev>
In-Reply-To: <499866.patch.09c46eb4a36f@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev> <499866.patch.09c46eb4a36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866#discussion_r2935860487
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
> @@ -137,7 +135,9 @@ in
>        let
>          mkThrow = ver: throw "graylog-${ver} was removed, please upgrade your graylog version.";
>          base =
> -          if lib.versionAtLeast config.system.stateVersion "25.05" then
> +          if lib.versionAtLeast config.system.stateVersion "25.11" then
> +            pkgs.graylog-6_3
> +          else if lib.versionAtLeast config.system.stateVersion "25.05" then
>              pkgs.graylog-6_0

This should make it easier in the future to remove old aliases:
```suggestion
            mkThrow "6_0"
```
