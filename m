From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: add build options
Date: Sun, 09 Nov 2025 03:30:39 +0000
Message-ID: <458405.rc2507582833@nixpkgs.nixlore.dev>
In-Reply-To: <458405.patch.5049f48dfaea@nixpkgs.nixlore.dev>
References: <458405@nixpkgs.nixlore.dev> <458405.patch.5049f48dfaea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458405#discussion_r2507582833
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
> @@ -16,12 +16,18 @@
> [...]
>  }:
>  
>  let
>    rpathLibs = [
>      fftwFloat
>    ];
> +
> +  mesonPlugins = lib.mesonOption "plugins" "[${lib.concatMapStringsSep "," (x: "\"${x}\"") plugins}]";

nit(not blocking): I would prefer declarations scoped closer to usages. Seems to only be used once too, not sure why it was moved up here.
