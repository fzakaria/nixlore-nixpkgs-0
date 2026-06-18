From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sniffnet: install package when enabled
Date: Thu, 18 Jun 2026 03:21:11 +0000
Message-ID: <532814.rc3432758301@nixpkgs.nixlore.dev>
In-Reply-To: <532814.patch.3ef4f905369f@nixpkgs.nixlore.dev>
References: <532814@nixpkgs.nixlore.dev> <532814.patch.3ef4f905369f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532814#discussion_r3432758301
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sniffnet.nix b/nixos/modules/programs/sniffnet.nix
> @@ -17,6 +17,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.sniffnet ];
> +

Looks like it's not needed?

https://github.com/NixOS/nixpkgs/blob/7890ba0a99c064446fe2178ef2f8e3abdf6ec42a/nixos/modules/security/wrappers/default.nix#L292

Adds the binary specified in the `security.wrappers.source` to the path already.

more
And even if the `environment.systemPackages` entry is added it will not be the one picked up when running the command directly, but the one in `/run/wrappers/bin` will be used because it comes first in the `PATH`. So you need to use it via abs path `/run/current-system/sw/bin/<program>` but why use the binary without the correct permissions.
