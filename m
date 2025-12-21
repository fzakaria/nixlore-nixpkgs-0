From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 00:06:02 +0000
Message-ID: <472353.rc2637447326@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637444623@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637444623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637447326
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server/default.nix b/nixos/modules/services/networking/bore/server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      description = "Definition of bore remote proxy servers.";
> +      default = { };
> +    };
> +  };
> +
> +  config =
> +    let
> +      enabledServices = lib.filterAttrs (_: v: v.enable) cfg.servers;

Other than internal benefits, this pattern allows users to define potentially conflicting names, e.g.:

```nix
some.submodule.a = lib.mkIf foo {
  name = "not-a-or-b";
};
some.submodule.b = lib.mkIf bar {
  name = "not-a-or-b";
};
```

This is usually a good thing.
