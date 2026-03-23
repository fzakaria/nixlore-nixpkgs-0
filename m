From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katana-usb-audio: init at unstable-2026-03-20; nixos/katana-usb-audio: init
Date: Mon, 23 Mar 2026 20:22:18 +0000
Message-ID: <501771.rc2977388887@nixpkgs.nixlore.dev>
In-Reply-To: <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev> <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771#discussion_r2977388887
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/katana-usb-audio/default.nix b/pkgs/os-specific/linux/katana-usb-audio/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "UDEV_RULES_DIR=$(out)/etc/udev/rules.d"
> +  ];
> +
> +  patches = [ ./makefile.patch ];
> +
> +  preBuild = ''
> +    substituteInPlace 99-katana-usb-audio.rules \
> +     --replace-fail "/bin/sh" "${lib.getExe bash}"

I wonder if `pkgs.runtimeShell` might be a better choice. It doesn’t require Bash specifically.


```suggestion
     --replace-fail "/bin/sh" "${pkgs.runtimeShell}"
```

Those udev rules look rather ugly and I wonder if there is a more elegant way to do this.

Even if keeping the basic mechanism, the actions can easily be combined into one, and the match should probably be limited to `add` actions. But a change like that should probably be upstreamed.
