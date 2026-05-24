From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 24 May 2026 12:02:13 +0000
Message-ID: <523462.rc3294399103@nixpkgs.nixlore.dev>
In-Reply-To: <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3294399103
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,113 @@
> [...]
> +      }
> +      {
> +        assertion = lib.all (sched: lib.elem sched schedulers) (lib.attrNames cfg.config.scheds or { });
> +        message = "All schedulers in the configuration must be provided by the selected scx package.";
> +      }
> +    ];
> +
> +    services.scx-loader.config = {

```suggestion
    services.scx-loader.config = cfg.config // {
```
