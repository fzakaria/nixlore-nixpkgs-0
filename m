From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 20:09:49 +0000
Message-ID: <440052.rc2457113739@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2457113739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,224 @@
> [...]
> +          CONCOURSE_BAGGAGECLAIM_BIND_IP = cfg.p2p.bindIP;
> +          CONCOURSE_BAGGAGECLAIM_P2P_INTERFACE_NAME_PATTERN = cfg.p2p.interfaceNamePattern;
> +          CONCOURSE_BAGGAGECLAIM_P2P_INTERFACE_FAMILY = cfg.p2p.interfaceFamily;
> +
> +          CONCOURSE_RUNTIME = cfg.runtime.type;
> +          CONCOURSE_RESOURCE_TYPES = lib.defaultTo "${pkgs.concourse.resource-types}" cfg.resourceTypes;
> +        }
> +        // lib.ifEnable useContainerd {

ifEnable is deprecated. 

```suggestion
        // lib.optionalAttrs useContainerd {
```
