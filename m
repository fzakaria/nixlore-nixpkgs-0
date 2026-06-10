From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plover_{4,5}: install desktop entry
Date: Wed, 10 Jun 2026 21:33:32 +0000
Message-ID: <530368.rc3391653477@nixpkgs.nixlore.dev>
In-Reply-To: <530368.rc3391492649@nixpkgs.nixlore.dev>
References: <530368@nixpkgs.nixlore.dev> <530368.rc3391492649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530368#discussion_r3391653477
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
> @@ -124,6 +124,10 @@ buildPythonPackage (finalAttrs: {
>      "test/gui_qt/test_i18n_files.py" # babel errors
>    ];
>  
> +  postInstall = ''
> +    install -Dm 444 linux/plover.desktop $out/share/applications/plover.desktop

i'm not sure i follow. desktop entries should not have absolute paths (see #308324), so `Exec=plover` seems correct. an icon would be nice, but i'm not sure where we'd source the icons that usually go in `$out/share/icons/hicolor/...`. and `Icon=plover` seems correct (other than not having real icons for it, of course) in theory; e.g. the `firefox.desktop` shipped as part of `firefox` in nixpkgs has `Icon=firefox`.
