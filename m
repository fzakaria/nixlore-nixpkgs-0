From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzvm: 1.0.0 -> 1.1.0
Date: Sat, 31 Oct 2026 19:25:34 +0000
Message-ID: <581479.rc4433011194@nixpkgs.nixlore.dev>
In-Reply-To: <581479.patch.34111584b1e8@nixpkgs.nixlore.dev>
References: <581479@nixpkgs.nixlore.dev> <581479.patch.34111584b1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581479#discussion_r4433011194
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
> @@ -220,6 +240,14 @@ in
>              writable store. Enable virtualisation.writableStoreUseTmpfs.
>            '';
>          }
> +        {
> +          assertion = vzCfg.idleTimeout != null -> vzCfg.forwardPorts != [ ];
> +          message = ''
> +            virtualisation.vz.idleTimeout boots guest on first forwarded

Should this be marked as and option?

```suggestion
            {option}`virtualisation.vz.idleTimeout` boots guest on first forwarded
```
