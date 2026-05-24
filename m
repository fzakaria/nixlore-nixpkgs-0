From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 24 May 2026 15:48:38 +0000
Message-ID: <523462.rc3294905278@nixpkgs.nixlore.dev>
In-Reply-To: <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3294905278
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,105 @@
> [...]
> +      {
> +        assertion =
> +          cfg.config.default_sched == null || lib.elem (cfg.config.default_sched) ([ "" ] ++ schedulers);
> +        message =
> +          "The default scheduler must be one of the supported schedulers: "
> +          + lib.concatStringsSep ", " schedulers
> +          + ", or an empty string to not start any scheduler on default.";
> +      }

```suggestion
```
