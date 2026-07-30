From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Thu, 30 Jul 2026 15:36:10 +0000
Message-ID: <545183.rc3684070831@nixpkgs.nixlore.dev>
In-Reply-To: <545183.rc3679855502@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.rc3679855502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3684070831
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pumpkin-mc.nix b/nixos/modules/services/games/pumpkin-mc.nix
> @@ -0,0 +1,1078 @@
> [...]
> +    };
> +  };
> +
> +  # Whether the imported/freeform settings attempt to set a secret in plaintext.
> +  hasSecret = path: settings: (lib.attrByPath path null settings) != null;
> +
> +  existingSettings =
> +    if cfg.settingsFile != null then builtins.fromTOML (builtins.readFile cfg.settingsFile) else { };

yeah i tried to be fancy, but your right thats stupendess. I removed it; there is already a free form object for arbitrary settings. Thats resolved.
