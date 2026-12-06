From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mihomo: add `bindPrivilegedPorts` option
Date: Sun, 06 Dec 2026 14:02:03 +0000
Message-ID: <580494.rc4817095362@nixpkgs.nixlore.dev>
In-Reply-To: <580494.patch.4535196ba6a0@nixpkgs.nixlore.dev>
References: <580494@nixpkgs.nixlore.dev> <580494.patch.4535196ba6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580494#discussion_r4817095362
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
> @@ -134,9 +139,11 @@ in
>          SystemCallFilter = "@system-service bpf";
>          UMask = "0077";
>        }
> +      // lib.optionalAttrs (cfg.tunMode || cfg.bindPrivilegedPorts) {
> +        PrivateUsers = false;

```suggestion
        # Ambient capabilities are scoped to the service's user namespace; PrivateUsers
        # must be off for CAP_NET_BIND_SERVICE to apply in the host network namespace.
        PrivateUsers = false;
```
