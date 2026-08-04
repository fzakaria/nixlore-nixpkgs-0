From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/act: init
Date: Tue, 04 Aug 2026 07:57:47 +0000
Message-ID: <549034.rc3710503126@nixpkgs.nixlore.dev>
In-Reply-To: <549034.rc3710136488@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev> <549034.rc3710136488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034#discussion_r3710503126
X-GitHub-Login: yzhou216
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

I can't speak for everyone, but I've only gotten it to work with podman.  I'm happy to hear more opinions on which one is better.
