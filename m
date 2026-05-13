From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Wed, 13 May 2026 20:48:17 +0000
Message-ID: <508733.rc3237360370@nixpkgs.nixlore.dev>
In-Reply-To: <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r3237360370
X-GitHub-Login: SuperSandro2000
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

Do we want to use lib.getName here?
