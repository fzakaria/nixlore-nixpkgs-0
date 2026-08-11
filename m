From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Tue, 11 Aug 2026 16:53:39 +0000
Message-ID: <549846.rc3759981962@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3759924561@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3759924561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3759981962
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreqos.nix b/nixos/tests/libreqos.nix
> @@ -0,0 +1,103 @@
> [...]
> +          };
> +          tuning.stop_irq_balance = false;
> +        };
> +      };
> +
> +      systemd.tmpfiles.rules =
> +        let
> +          network = pkgs.writeText "network.json" (

i thought about this but for shaped devices and network.json config, most deployments they are mutable and in the docs upstream mentioned operators can use script to dynamically generate these files

im using this only for tests
