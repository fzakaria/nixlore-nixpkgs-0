From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Sun, 15 Feb 2026 17:41:15 +0000
Message-ID: <490062.rc2809749174@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.43580e433137@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.43580e433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2809749174
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -157,14 +161,34 @@ in
> [...]
> +                "~CAP_PERFMON"
> +              ];
> +            };
> +          };
> +          virtual = {
> +            path = "${config.services.reaction.package.plugins.reaction-plugin-virtual}/bin/reaction-plugin-virtual";
> +          };
> +        };

```suggestion
      # pre-configure official plugins when enabled
      services.reaction.settings = {
        plugins = {
          ipset = lib.mkIf cfg.plugins.ipset {
            path = "${config.services.reaction.package.plugins.reaction-plugin-ipset}/bin/reaction-plugin-ipset";
            systemd = cfg.runAsRoot;
            systemd_options = {
              CapabilityBoundingSet = [
                "~CAP_NET_ADMIN"
                "~CAP_PERFMON"
              ];
            };
          };
          virtual = lib.mkIf cfg.plugins.virtual {
            systemd = cfg.runAsRoot;
            path = "${config.services.reaction.package.plugins.reaction-plugin-virtual}/bin/reaction-plugin-virtual";
          };
        };

```
