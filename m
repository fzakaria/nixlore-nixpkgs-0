From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 13:51:18 +0000
Message-ID: <587981.rc4615025034@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4615025034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118135118.cweKb1OjRzJnkh-PovyaeQTLT6yhI36yBAyXIrDgq_Q@z>

> diff --git a/nixos/modules/services/networking/playit.nix b/nixos/modules/services/networking/playit.nix
> @@ -0,0 +1,144 @@
> [...]
> +          "~@resources"
> +        ];
> +        NoNewPrivileges = true;
> +        CapabilityBoundingSet = [ "" ];
> +      };
> +    };
> +
> +    services.logrotate.settings = lib.mkIf cfg.logrotate.enable {

Can we use journald instead? maybe via /dev/log?
