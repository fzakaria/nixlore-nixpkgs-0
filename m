From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Sun, 05 Apr 2026 17:14:53 +0000
Message-ID: <499866.rc3037113538@nixpkgs.nixlore.dev>
In-Reply-To: <499866.patch.09c46eb4a36f@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev> <499866.patch.09c46eb4a36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866#discussion_r3037113538
X-GitHub-Login: phaer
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

Think we can drop this. You are removing that version below and anything that old has been EOL for a while now
