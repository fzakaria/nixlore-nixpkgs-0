From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 25 Dec 2025 12:21:40 +0000
Message-ID: <440052.rc2646943081@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2646943081
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,220 @@
> [...]
> +          CONCOURSE_CONTAINERD_CNI_PLUGINS_DIR = "${pkgs.cni-plugins}/bin";
> +        }
> +        // lib.optionalAttrs useGuardian {
> +          CONCOURSE_GARDEN_BIN = cfg.runtime.bin;
> +          CONCOURSE_GARDEN_CONFIG = cfg.runtime.configFile;
> +          CONCOURSE_GARDEN_DNS_SERVER = cfg.runtime.dnsServer;
> +        }
> +        // cfg.environment;

In the spirit of [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), I'd suggest that you simply define `environment` as a freeform modules and pass environment variables directly.
An example is https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/development/corteza.nix.
