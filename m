From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Mon, 27 Apr 2026 10:23:55 +0000
Message-ID: <511476.rc3146545856@nixpkgs.nixlore.dev>
In-Reply-To: <511476.patch.bdb94e30e42f@nixpkgs.nixlore.dev>
References: <511476@nixpkgs.nixlore.dev> <511476.patch.bdb94e30e42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511476#discussion_r3146545856
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,56 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      etc."logid.cfg".text = lib.mkIf (cfg.config != "") cfg.config;

I think it would make more sense to just write the config to a new derivation and then change the systemd Exec= to `"${lib.getExe cfg.package} -c ${configFile.outPath}` or similar, instead of clogging up /etc
