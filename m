From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Mon, 27 Oct 2025 14:51:25 +0000
Message-ID: <456076.rc2465988283@nixpkgs.nixlore.dev>
In-Reply-To: <456076.rc2465958016@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev> <456076.rc2465958016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#discussion_r2465988283
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
> @@ -7,9 +7,14 @@
> [...]
> -    ) (lib.mkDefault config.hardware.facter.report.system);
> -  };
> +  nixpkgs =
> +    lib.optionalAttrs
> +      (
> +        !(options ? virtualisation.test)
> +        && config.hardware.facter.report.system or null != null
> +        && !options.nixpkgs.pkgs.isDefined

So this looks more correct to me:


```diff
      (
        !(options ? virtualisation.test)
        && config.hardware.facter.report.system or null != null
-       && !options.nixpkgs.pkgs.isDefined
      )
      {
-        hostPlatform = lib.mkDefault config.hardware.facter.report.system;
+        hostPlatform = lib.mkIf (!options.nixpkgs.pkgs.isDefined) *lib.mkDefault config.hardware.facter.report.system);
      };
}
```

but I am not sure how this actually works with read-only. The vm test also imports that, which is why I added `options ? virtualisation.test`. If I drop that, than I get infinite recursion again.
