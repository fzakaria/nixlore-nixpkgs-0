From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Wed, 21 Jan 2026 16:45:37 +0000
Message-ID: <479132.rc2713435399@nixpkgs.nixlore.dev>
In-Reply-To: <479132.rc2708094862@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.rc2708094862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2713435399
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    chmod -R u+w node_modules packages
> +    patchShebangs node_modules
> +    patchShebangs packages/desktop/node_modules
> +
> +    mkdir -p packages/desktop/src-tauri/sidecars
> +    cp ${opencode}/bin/opencode packages/desktop/src-tauri/sidecars/opencode-cli-${stdenv.hostPlatform.rust.rustcTarget}
> +  '';
> +

> gstreamer setup hook already adds GST_PLUGIN_SYSTEM_PATH_1_0 with wrapGAppsHook4 no? 

Damn, I was using `wrapGAppsHook3`, since gtk3 was being used, so I thought `wrapGAppsHook4` wouldn't work here. Totally my mistake!

> also opencode desktop works fine on wayland for me with OC_ALLOW_WAYLAND=1, whats the reason to force set x11?

I was trying things out and it slipped through, my bad!

I guess I will close the review, since with `wrapGAppsHook4` the changes are not needed!
