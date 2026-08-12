From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Wed, 12 Aug 2026 15:29:43 +0000
Message-ID: <549846.rc3767838512@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3759883976@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3759883976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3767838512
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,181 @@
> [...]
> +        message = "services.libreqos.settings must contain exactly one of the `bridge` or `single_interface` sections";
> +      }
> +    ];
> +
> +    services.libreqos.settings = {
> +      version = "1.5"; # must be 1.5
> +      lqos_directory = "/var/lib/libreqos";
> +      node_id = lib.mkDefault (builtins.hashString "sha256" config.networking.fqdnOrHostName);

i didn't find it, could you link it here?

also to me it seems that making this a eval time knob is better than deferring to runtime
