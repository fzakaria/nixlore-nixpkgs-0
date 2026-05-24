From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 24 May 2026 10:24:04 +0000
Message-ID: <523462.rc3294259764@nixpkgs.nixlore.dev>
In-Reply-To: <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3294259764
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,127 @@
> [...]
> +            }
> +          );
> +        }
> +      );
> +      description = ''
> +        The custom flags for a specific scheduler.
> +      '';
> +    };

This does not comply with [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count). In practice, only a single settings or config option is needed. Having to convert the structure of the `scx_loader.toml` config file into the configuration structure you defined means I need to understand two sets of configurations. This is completely unreasonable.
