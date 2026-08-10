From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: harden systemd service
Date: Mon, 10 Aug 2026 05:18:21 +0000
Message-ID: <547944.rc3746812844@nixpkgs.nixlore.dev>
In-Reply-To: <547944.patch.8fa7cef2559e@nixpkgs.nixlore.dev>
References: <547944@nixpkgs.nixlore.dev> <547944.patch.8fa7cef2559e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547944#discussion_r3746812844
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -71,6 +71,41 @@ in
> [...]
> +        PrivateDevices = true;
> +        PrivateUsers = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +        RestrictSUIDSGID = true;
> +        RemoveIPC = true;
> +        UMask = "0022";

I think this should be dropped since `0022` is already the default. And setting it defensively forces users to use something like `mkForce` to override.
```suggestion
```
