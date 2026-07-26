From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sun, 26 Jul 2026 22:46:11 +0000
Message-ID: <521006.rc3653610776@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3653610776
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
> @@ -0,0 +1,69 @@
> [...]
> +      packages = [ cfg.package ];
> +      services.netplan-configure.wantedBy = mkIf cfg.enable [ "sysinit.target" ];
> +      tmpfiles.settings."netplan"."/run/netplan".d = {
> +        user = "root";
> +        group = "root";
> +        mode = "0700";
> +      };
> +    };

This belongs in the test definition. We don't always need the directory for the runtime configs.
