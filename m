From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Wed, 17 Dec 2025 11:47:30 +0000
Message-ID: <470084.rc2626747658@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2620603458@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2620603458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2626747658
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    wl-clipboard
> +    imagemagick
> +    wget
> +    python3
> +  ]
> +  ++ lib.optionals (stdenvNoCC.hostPlatform.system == "x86_64-linux") [
> +    gpu-screen-recorder
> +  ];

@bokicoder - re: Python. The calendar service (in `Services/Location/CalendarService.qml`) calls out to the Python scripts in `Bin/`. So I'd reckon even Python is a dependency for full functionality, no?

@azey7f's suggestion (if I understand it correctly) to have an output with and without the full set of dependencies might be an easy solution here. Although I'd lean towards making the one with full functionality the default, and adding a "basic" configuration for those who want to cut down on dependencies as much as possible. The whole appeal of noctalia-shell is to offer all the functionality you expect from a desktop shell.

Also what about the ffmpeg dependency? The arch package apparently depends on it (see @azey7f's comment above) - should we add it here, too?
