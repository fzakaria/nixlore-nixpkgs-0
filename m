From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Tue, 01 Dec 2026 18:26:16 +0000
Message-ID: <546003.rc4758916307@nixpkgs.nixlore.dev>
In-Reply-To: <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r4758916307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tailscale-serve.nix b/nixos/tests/tailscale-serve.nix
> @@ -0,0 +1,76 @@
> [...]
> +      enable = true;
> +      package = tailscaleTestPackage;
> +      disableUpstreamLogging = true;
> +      serve.enable = true;
> +      serve.services.test.endpoints."tcp:80" = "http://127.0.0.1:8080";
> +    };
> +
> +    systemd.services.tailscale-wait-online.serviceConfig.TimeoutStartSec = "20s";

```suggestion
```
if we change this, the whole test is not that great
