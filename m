From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Tue, 17 Feb 2026 14:38:17 +0000
Message-ID: <490062.rc2817378241@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.43580e433137@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.43580e433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2817378241
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -157,14 +174,37 @@ in
> [...]
> +                "~CAP_NET_ADMIN"
> +                "~CAP_PERFMON"
> +              ];
> +            };
> +          };
> +          virtual = lib.mkIf cfg.plugins.virtual.enable {
> +            systemd = lib.mkDefault cfg.runAsRoot;
> +            path = "${config.services.reaction.package.plugins.reaction-plugin-virtual}/bin/reaction-plugin-virtual";

```suggestion
            path = "${cfg.package.plugins.reaction-plugin-virtual}/bin/reaction-plugin-virtual";
```
