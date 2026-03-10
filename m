From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland2: init at 1.0.1
Date: Tue, 10 Mar 2026 22:28:23 +0000
Message-ID: <497342.c4034876793@nixpkgs.nixlore.dev>
In-Reply-To: <497342@nixpkgs.nixlore.dev>
References: <497342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4034876793
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: Despite the docs on the Nvidia side saying so, I could not get the driver to take precedence without doing the following:
> 
> ```nix
> # (config abridged, assume package is declared locally elsewhere)
> {
>   config = {
>     hardware.graphics.extraPackages = [ egl-wayland2 ];
>     hardware.nvidia = {
>       open = false;
>       package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
>         version = "580.126.18";
>         # ...
>         postInstall = ''
>           rm $out/share/egl/egl_external_platform.d/10_nvidia_wayland.json
>         '';
>       };
>     };
>   };
> }
> ```
> 
> Anyone with experience here and any suggestions are appreciated!

it's a known bug with pre 595 drivers. The priorities were flipped the other way. Hence when in 590 driver, egl-wayland2 was actually prefixed with 99 rather than the correct 09. I wonder if installing it to both prefix 09, and also prefix 100 or something would get around this.
