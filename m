From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Fri, 02 Oct 2026 21:37:41 +0000
Message-ID: <566996.rc4170044976@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150207064@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150207064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4170044976
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +    libxrandr
> +    ocl-icd
> +    openssl
> +    pcsclite
> +    sane-backends
> +    vte # provides Vte-2.91.typelib, needed by the install wizard
> +    zlib
> +  ];

Thanks for the detailed audit — added fontconfig, cairo, libdrm, cups, udev, dbus, gnutls, unixodbc, vulkan-loader, SDL2, libxcomposite/libxfixes/libxrender/libxxf86vm/libxinerama, libva/libv4l/ncurses, and libcap (the one I'd missed after the first pass — rebuilt locally on x86_64-linux to confirm it lands on the RUNPATH and the build still succeeds). Left out samba4/libkrb5 per your note that they're probably droppable. Also took the `runtimeLibNames`-derives-both-lists refactor — much cleaner than the two hand-maintained 28-line lists, thanks for the suggestion.
