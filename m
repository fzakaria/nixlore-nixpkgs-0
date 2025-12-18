From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 16:05:15 +0000
Message-ID: <471934.rc2631677078@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2631677078
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,160 @@
> [...]
> +        CapabilityBoundingSet = if cfg.allowNetworkAdmin then [ "CAP_NET_ADMIN" ] else [ "" ];
> +        AmbientCapabilities = lib.mkIf cfg.allowNetworkAdmin [ "CAP_NET_ADMIN" ];
> +
> +        SystemCallFilter = [ "@system-service" ];
> +        SystemCallArchitectures = "native";
> +
> +        RestrictNamespaces = true;
> +        PrivateUsers = true;

When `allowNetworkAdmin` is true, both `PrivateUsers = true` (line 124) and `CAP_NET_ADMIN` capabilities are set. However, `PrivateUsers` creates a user namespace which is incompatible with capabilities like `CAP_NET_ADMIN`. This will cause the service to fail to start when `allowNetworkAdmin` is enabled. Consider setting `PrivateUsers = !cfg.allowNetworkAdmin` to disable the private user namespace when network admin capabilities are needed.
```suggestion
        PrivateUsers = !cfg.allowNetworkAdmin;
```
