From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmptrapd: init
Date: Fri, 24 Apr 2026 12:13:15 +0000
Message-ID: <513066.rc3137589010@nixpkgs.nixlore.dev>
In-Reply-To: <513066.patch.1713d6eab722@nixpkgs.nixlore.dev>
References: <513066@nixpkgs.nixlore.dev> <513066.patch.1713d6eab722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513066#discussion_r3137589010
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmptrapd.nix b/nixos/modules/services/monitoring/snmptrapd.nix
> @@ -0,0 +1,97 @@
> [...]
> +    };
> +
> +    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [
> +      cfg.port
> +    ];
> +  };
> +
> +  meta.maintainers = [ lib.maintainers.kashu-02 ];

`lib.maintainers.kashu-02` is not valid Nix attribute selection because the maintainer name contains a hyphen; this parses as subtraction and will fail evaluation. Use a quoted attribute (e.g. `lib.maintainers."kashu-02"`) or rename the maintainer key to one that doesn’t require quoting.
```suggestion
  meta.maintainers = [ lib.maintainers."kashu-02" ];
```
