From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/act: init
Date: Tue, 04 Aug 2026 14:27:39 +0000
Message-ID: <549034.rc3713442030@nixpkgs.nixlore.dev>
In-Reply-To: <549034.patch.fea47222309e@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev> <549034.patch.fea47222309e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034#discussion_r3713442030
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/act.nix b/nixos/modules/programs/act.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    virtualisation.podman = lib.mkIf (!config.virtualisation.docker.enable) {
> +      enable = true;
> +      dockerSocket.enable = true;

Act uses the `DOCKER_HOST` environment variable, which (from what I can tell) this option doesn't set.
