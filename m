From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Wed, 09 Sep 2026 19:51:43 +0000
Message-ID: <543078.rc3972422511@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3972422511
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -229,8 +229,13 @@ in
>        "clocksource=acpi_pm"
>      ];
>  
> -    # `xwininfo' is used by the test driver to query open windows.
> -    environment.systemPackages = [ pkgs.xwininfo ];
> +    # `xwininfo' is used by the test driver to query open windows. Unlike a
> +    # QEMU machine, an nspawn container has no monitor that can capture its
> +    # display, so the test driver uses `xwd' inside the container instead.

Suggestion (feel free to disregard): move the "Unlike a QEMU machine..." part of the comment closer to the `lib.optional` codepath.
