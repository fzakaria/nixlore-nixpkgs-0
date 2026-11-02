From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Mon, 02 Nov 2026 20:07:55 +0000
Message-ID: <577887.rc4447173095@nixpkgs.nixlore.dev>
In-Reply-To: <577887.rc4390957990@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.rc4390957990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4447173095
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

some reasons to not bake this in (just yet):

- would link program locations to linkfarms, while quite some programs tend to expect their overall directories to be writable for the purpose of state
- makes it impure even outside the nix store, which seems counter-intuitive for a nix module system type
- would depend on system-specific rendering to the target files

an alternative to such rendering would seem handling this the functional way, explicitly teaching the relevant program modules about the relevant location.
