From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 26 Jan 2026 14:53:33 +0000
Message-ID: <479132.rc2727924944@nixpkgs.nixlore.dev>
In-Reply-To: <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2727924944
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  gtk3,
> +  libsoup_3,
> +  librsvg,
> +  libappindicator-gtk3,
> +  glib-networking,
> +  openssl,
> +  webkitgtk_4_1,
> +  gst_all_1,

Sorry for the missunderstanding, but I think this isn't needed when `wrapGAppsHook4` is used. @gigamonster256 pointed me towards my error. I was using version 3, which needed `gst_all_1`, but with version 4 the package is included automatically and the environmental variable is set accordingly! I tested building and running it on my linux machine without `gst_all_1` and with `wrapGAppsHook4`, and it worked fine!
If I am wrong with this, feel free to correct me!
