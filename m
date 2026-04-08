From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 08 Apr 2026 08:58:53 +0000
Message-ID: <506150.rc3050258528@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3050258528
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +        mainProgram = "mpm";
> +      };
> +    };
> +in
> +(
> +  if stdenvNoCC.hostPlatform.isLinux && build_as_for_nixos then
> +    buildFHSEnv {

And yes, this is where I use the optional `build_as_for_nixos`.

I imagine that someone may prefer something like this on Ubuntu or Arch, btw:

```nix
mpm = pkgs.callPackage pkgs.mpm { build_as_for_nixos = false; };
```
