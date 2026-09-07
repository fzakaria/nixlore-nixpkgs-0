From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Mon, 07 Sep 2026 05:06:45 +0000
Message-ID: <469020.rc3946690233@nixpkgs.nixlore.dev>
In-Reply-To: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3946690233
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -28,40 +24,54 @@ let
> [...]
>    '';
>  
> +  # Internal config values
>    defaultConfig = {
> +    path = "/run/current-system/sw/bin";
> +    service_name = "ly";
> +
> +    tty = 1;

I wasn't able to find anything about this option in the upstream code, but I vaguely recall that `services.xserver.tty` was removed in favor of having `systemd-logind` be in charge of dynamically choosing a tty. Maybe it would be better left like that?
