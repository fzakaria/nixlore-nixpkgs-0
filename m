From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sun, 12 Jul 2026 15:00:48 +0000
Message-ID: <535285.rc3566536162@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3562949341@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3562949341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3566536162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    export PATH=$PATH:${
> +      lib.makeBinPath [
> +        esphome
> +        platformio
> +        git

Then that's because esphome isn't packaged properly. Since it's now in python3Packages it shouldn't use makeWrapperArgs but we should patch in the absolute paths to these binaries.
