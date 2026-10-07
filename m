From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: add immich-admin wrapper
Date: Wed, 07 Oct 2026 14:34:20 +0000
Message-ID: <451949.rc4208215980@nixpkgs.nixlore.dev>
In-Reply-To: <451949.patch.5ff5041111ed@nixpkgs.nixlore.dev>
References: <451949@nixpkgs.nixlore.dev> <451949.patch.5ff5041111ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451949#discussion_r4208215980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -444,6 +479,8 @@ in
>        };
>      };
>  
> +    environment.systemPackages = lib.optional cfg.enableAdminWrapper adminWrapper;

```suggestion
    environment.systemPackages = lib.mkIf cfg.enableAdminWrapper [ adminWrapper ];
```
