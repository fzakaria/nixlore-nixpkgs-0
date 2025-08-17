From: "drafolin" <drafolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Sun, 17 Aug 2025 02:27:44 +0000
Message-ID: <434361.rc2280692108@nixpkgs.nixlore.dev>
In-Reply-To: <434361.rc2280689907@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.rc2280689907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2280692108
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neolight/package.nix b/pkgs/by-name/ne/neolight/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  };
> +
> +  postInstall = ''
> +    cd $out/share/X11/xkb
> +    cp $neolightSrc/linux/neolight_symbols symbols/neolight
> +    cp $neolightSrc/linux/neolight_types types/neolight
> +
> +    ${ed}/bin/ed -v rules/evdev.xml <<EOF

sorry! thought the three lines were selected.

the ed command is the one i saw was used in the implementation of `services.xserver.xkb.extraLayouts`. It allows to edit a file in-place.

As for the file itself, it's used to be displayed, for example, in gnome tweaks, as a checkbox you can simply tick to enable neolight.
