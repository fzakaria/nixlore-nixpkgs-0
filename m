From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 07:50:14 +0000
Message-ID: <545814.rc3740284807@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740284807
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,180 @@
> [...]
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProtectSystem = "strict";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +        ];

Wouldn't this also cut the service off from nscd access through NSS? It probably still finds a backup solution for domain lookups on most NixOS setups, but I'm guessing it's not before failing to open nscd's unix socket on every domain resolution. Maybe it would be reasonable to allow `AF_UNIX` here?
