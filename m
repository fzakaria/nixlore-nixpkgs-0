From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/act: init
Date: Fri, 14 Aug 2026 04:29:44 +0000
Message-ID: <549034.rc3781117994@nixpkgs.nixlore.dev>
In-Reply-To: <549034.rc3713442030@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev> <549034.rc3713442030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034#discussion_r3781117994
X-GitHub-Login: yzhou216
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

https://github.com/NixOS/nixpkgs/pull/549034#discussion_r3781117106
