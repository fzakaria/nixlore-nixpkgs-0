From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luma-core: init at 2.5.1
Date: Sun, 03 Aug 2025 10:02:03 +0000
Message-ID: <430477.rc2249909371@nixpkgs.nixlore.dev>
In-Reply-To: <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
References: <430477@nixpkgs.nixlore.dev> <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430477#discussion_r2249909371
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ] ++ optional-dependencies.complete;
> +
> +  optional-dependencies = lib.fix (self: {
> +    gpio = [ rpi-gpio ];
> +    spi = [ spidev ];
> +    ftdi = [ pyftdi ];
> +    complete = self.gpio ++ self.spi ++ self.ftdi;
> +  });

no need to use lib.fix, as the top-level attrs are recursive:
```suggestion
  optional-dependencies = {
    gpio = [ rpi-gpio ];
    spi = [ spidev ];
    ftdi = [ pyftdi ];
    complete = with optional-dependencies; gpio ++ spi ++ ftdi;
  };
```
