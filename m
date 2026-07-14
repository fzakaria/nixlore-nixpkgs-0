From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 15:20:52 +0000
Message-ID: <535285.rc3580299272@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3579960394@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3579960394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3580299272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,240 @@
> [...]
> +    esphome-dashboard
> +    esphome-glyphsets
> +    freetype-py
> +    icmplib
> +    jinja2
> +    paho-mqtt
> +    pillow
> +    platformio

> I haven't yet read about any documented rationale here why platformio (and esptool) must be avoided as a dependency at all costs.

It would make things unecessarily complicated. The platformio package pins certain versions of Python packages, which it couldn't within python3Packages. So since it's not really imported but rather the executable being called, let's avoid that complication.



> it specifies platformio as a dependency

It doesn't thanks to `ESPHOME_USE_SUBPROCESS`.
