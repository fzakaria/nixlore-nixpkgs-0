From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 03:37:48 +0000
Message-ID: <545814.rc3651664666@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3651592347@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3651592347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651664666
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,188 @@
> [...]
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.dataDir;
> +        Nice = cfg.nice;
> +        UMask = "0077";
> +        Restart = "on-failure";
> +        RestartSec = 10;
> +        TimeoutStopSec = 45;
> +      };

Implemented `LimitNOFILE = 65536` (matching upstream) and a broader sandbox: `DynamicUser`, an empty capability set, `ProtectSystem=strict`, the `ProtectKernel*` family, `RestrictNamespaces`, and `RestrictSUIDSGID`, among other restrictions. The final unit permits `AF_UNIX`, `AF_INET`, and `AF_INET6`, and applies `SystemCallFilter = [ "@system-service" ];`. `MemoryDenyWriteExecute` is explicitly false because Freenet JIT-compiles WASM contracts. The hardened service passes the current-master VM test.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
