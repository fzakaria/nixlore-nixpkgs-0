From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Wed, 13 May 2026 21:14:53 +0000
Message-ID: <508733.rc3237488020@nixpkgs.nixlore.dev>
In-Reply-To: <508733.rc3237360370@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.rc3237360370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r3237488020
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ++ lib.optionals with-clipboard [ wl-clipboard ]
> +  ++ lib.optionals with-hyprpicker [ hyprpicker ]
> +  ++ lib.optionals with-libnotify [ libnotify ];
> +
> +  postPatch = ''
> +    substituteInPlace hyprcap \
> +      --replace-fail 'readonly VERSION="DEV"' 'readonly VERSION="${finalAttrs.version}"' \
> +      --replace-fail 'readonly DMENU_COMMAND="fuzzel -d"' 'readonly DMENU_COMMAND="${menucmd.${menu.pname}}"'

Maybe I'm misunderstanding but I don't see how that would improve this. 
The command to invoke dmenu mode is different for different runners, hence the list I've made with some common ones.
In theory it would also be possible for a package name to differ from the binary name.

I guess I could add an optional param to specify the menu command so that any menu package could be used without needing to update this package.
