From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camera-streamer: init at 0.4.2
Date: Thu, 25 Jun 2026 09:19:37 +0000
Message-ID: <533137.rc3473246268@nixpkgs.nixlore.dev>
In-Reply-To: <533137.patch.d83c2d821bed@nixpkgs.nixlore.dev>
References: <533137@nixpkgs.nixlore.dev> <533137.patch.d83c2d821bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533137#discussion_r3473246268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camera-streamer/package.nix b/pkgs/by-name/ca/camera-streamer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  };
> +
> +  # not sure why these warnings aren't being an issue for the project maintainer
> +  # my best guess is it's because the project README specifices
> +  # "Debian Bookworm" as a requirement which provides gcc12 by default
> +  postPatch = ''
> +    sed -i 's|git submodule update.*||' Makefile
> +    sed -i 's/-Werror/-Werror -Wno-error=stringop-overflow -Wno-error=format -Wno-error=unused-result/' Makefile

Please use substituteInPlace and just remove -Werror
