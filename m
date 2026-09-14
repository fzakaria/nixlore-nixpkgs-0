From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Mon, 14 Sep 2026 14:41:14 +0000
Message-ID: <481862.rc4006328633@nixpkgs.nixlore.dev>
In-Reply-To: <481862.patch.0cba9669ef94@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev> <481862.patch.0cba9669ef94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#discussion_r4006328633
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -151,6 +151,8 @@ in
>        };
>      };
>  
> +    security.polkit.packages = lib.mkIf cfg.allowSmartCardAccess [ polkitRule ];

```suggestion
    security.polkit.packages = lib.optional cfg.allowSmartCardAccess polkitRule;
```
I think this'd be closer to the old version?
