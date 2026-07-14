From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 15:09:38 +0000
Message-ID: <535285.rc3580212304@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3579960394@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3579960394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3580212304
X-GitHub-Login: hesiod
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

I mean, generally there is breakage all over the place due to not making platformio available as a Python package, and the issue mentioned in #205250 is just one example of that. ESPHome reasonably assumes that if it specifies platformio as a dependency, then platformio will be available. I'd generally suggest making platformio a Python package as originally intended, but when I tried the same thing with the more trivial `esptool` in #537354 I got the impression based on your comments there is some important reason against it, but I still don't quite understand what that would be. Similarly, I haven't yet read about any documented rationale here why platformio (and esptool) must be avoided as a dependency at all costs.

Independently of that, in this specific case, it seems that on Linux I can remove platformio from `dependencies` without any downsides. Let's see if it still works on `aarch64-darwin` then.
