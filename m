From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include all rules from systemd in /etc
Date: Thu, 03 Sep 2026 08:11:35 +0000
Message-ID: <559314.rc3922445073@nixpkgs.nixlore.dev>
In-Reply-To: <559314.patch.ca3961f76815@nixpkgs.nixlore.dev>
References: <559314@nixpkgs.nixlore.dev> <559314.patch.ca3961f76815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559314#discussion_r3922445073
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -60,7 +53,7 @@ let
>            # We only include the out output here to avoid needing to include all
>            # other outputs in the installer tests as well
>            # We only need the udevadm command anyway
> -          pkgs.buildPackages.systemdMinimal.out
> +          config.systemd.package.out

Hey, this is all kinds of wrong.
we *can't* use the systemd of a system we are trying to install in `nativeBuildInputs`, it is the completely wrong platform. Trying to execute `udevadm` later for cross-system will explode with an exec format error.

If you REALLY want this, this may work:

```suggestion
          pkgs.buildPackages.systemdMinimal.out
        ];
        buildInputs = [
          config.systemd.package.out
        ];
        strictDeps = true;
```

`nativeBuildInputs` is certainly wrong, should be `buildInputs` if you are copying from it.

You could also try to replace the explicit `udevadm verify --resolve-names=late --no-style $out` with a `udevCheckHook` in `nativeInstallCheckInputs` and setting `doInstallCheck = true;`, that would probably be cleaner than doing something custom here.
