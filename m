From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Mon, 24 Aug 2026 13:13:21 +0000
Message-ID: <542371.rc3843765285@nixpkgs.nixlore.dev>
In-Reply-To: <542371.rc3839853365@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.rc3839853365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3843765285
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -15,20 +15,60 @@
> [...]
> +      name = "Bluetooth";
> +      sysFrameworks = [
> +        "IOKit"
> +        "IOBluetooth"
> +        "CoreBluetooth"
> +      ];
> +    }
> +    { name = "Sensors"; } # custom build (ObjC + Swift)

Addressed in 7c96ad83b54f. Sensors is now a `moduleConfigs` entry with its bridging header, `IOKit`, `IOReport`, and Objective-C source. The shared builder compiles `objcSource` when present
