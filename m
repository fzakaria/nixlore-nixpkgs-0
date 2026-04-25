From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Sat, 25 Apr 2026 21:06:17 +0000
Message-ID: <489889.rc3142568735@nixpkgs.nixlore.dev>
In-Reply-To: <489889.patch.1d1e96211ed2@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev> <489889.patch.1d1e96211ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#discussion_r3142568735
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -406,7 +378,7 @@ in
>            '';
>          }
>          {
> -          assertion = opt.pkgs.isDefined -> cfg.config == { };
> +          assertion = opt.pkgs.isDefined -> opt.config.highestPrio == 1500;

```nix
nix-repl> (lib.mkOptionDefault null).priority
1500
```

```suggestion
          assertion = opt.pkgs.isDefined -> opt.config.highestPrio == (lib.mkOptionDefault null).priority;
```

We should probably just make a constant out of that, next to `lib.modules.defaultOverridePriority`
