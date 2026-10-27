From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Tue, 27 Oct 2026 15:55:51 +0000
Message-ID: <577887.rc4390957990@nixpkgs.nixlore.dev>
In-Reply-To: <577887.patch.126525368651@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.patch.126525368651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4390957990
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -6,62 +6,61 @@
> [...]
> -      source = configFile;
> -    };
> +    environment.etc = lib.mapAttrs' (
> +      _name: file:
> +      lib.nameValuePair "lact/${file.target}" {
> +        inherit (file) enable source;
> +      }
> +    ) cfg.portable.files;

maybe we should allow overriding where the config should live, so as to not lock it into the system vs the user file space
