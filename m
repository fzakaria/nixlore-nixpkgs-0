From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Thu, 13 Aug 2026 14:07:31 +0000
Message-ID: <549846.rc3776068307@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3776022084@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3776022084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3776068307
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,177 @@
> [...]
> +      {
> +        assertion = (cfg.settings ? bridge) != (cfg.settings ? single_interface);
> +        message = "services.libreqos.settings must contain exactly one of the `bridge` or `single_interface` sections";
> +      }
> +    ];
> +
> +    services.libreqos.settings = {
> +      version = "1.5"; # must be 1.5

upstream decided to hard error when its not 1.5 lol
