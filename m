From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: complete components that need binaries in PATH
Date: Sat, 09 May 2026 13:53:08 +0000
Message-ID: <517718.rc3213234118@nixpkgs.nixlore.dev>
In-Reply-To: <517718.patch.bbb41edb4fd2@nixpkgs.nixlore.dev>
References: <517718@nixpkgs.nixlore.dev> <517718.patch.bbb41edb4fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517718#discussion_r3213234118
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -980,9 +981,10 @@ in
> [...]
> -      path = [
> -        pkgs.unixtools.ping # needed for ping
> -      ];
> +      path =
> +        lib.optional (useComponent "go2rtc") pkgs.go2rtc
> +        ++ lib.optional (useComponent "picotts") pkgs.picotts
> +        ++ lib.optional (any useComponent componentsUsingPing) pkgs.unixtools.ping;
>      };

`optionals` please. imo this is much more robust.
