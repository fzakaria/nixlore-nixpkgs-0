From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 02:43:04 +0000
Message-ID: <545814.rc3651592347@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651592347
X-GitHub-Login: Skyb0rg007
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

Increate `LimitNOFILE` here too

Also should add sandboxing options (ex. ProtectKernelLogs, RestrictNamespaces, RestrictSUIDSGID, etc.).
freenet runs code from untrusted users so we should aim for caution.

Definitely add RestrictAddressFamilies = AF_INET AF_INET6
