From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/act: init
Date: Tue, 04 Aug 2026 06:56:14 +0000
Message-ID: <549034.rc3710136488@nixpkgs.nixlore.dev>
In-Reply-To: <549034.patch.fea47222309e@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev> <549034.patch.fea47222309e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034#discussion_r3710136488
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/act.nix b/nixos/modules/programs/act.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    virtualisation.podman = lib.mkIf (!config.virtualisation.docker.enable) {
> +      enable = true;
> +      dockerSocket.enable = true;
> +    };

According to upstream doc:

> act is currently not supported with podman or other container backends (it might work, but it's not guaranteed)

Presumably, it is not a good idea to default to podman.
