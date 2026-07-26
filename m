From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 03:37:50 +0000
Message-ID: <545814.rc3651664701@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3651596022@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3651596022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651664701
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,188 @@
> [...]
> +        user = cfg.user;
> +        group = cfg.group;
> +        mode = "0700";
> +      };
> +    };
> +
> +    systemd.services.freenet-core = {
> +      description = "Freenet node";

Added first-class `gateway.enable`, `gateway.publicAddress`, and `gateway.publicPort` options. Normal peer operation remains the default; the VM test now uses the gateway options instead of passing `--is-gateway` through `extraArgs`.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
