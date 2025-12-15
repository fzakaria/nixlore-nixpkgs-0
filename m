From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-image-reaction: init at 1.3
Date: Mon, 15 Dec 2025 17:00:35 +0000
Message-ID: <471024.rc2620176777@nixpkgs.nixlore.dev>
In-Reply-To: <471024.rc2620168219@nixpkgs.nixlore.dev>
References: <471024@nixpkgs.nixlore.dev> <471024.rc2620168219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471024#discussion_r2620176777
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  installPhase = ''
> +    PLUGIN_ROOT="$out/lib/obs-plugins/obs-image-reaction"
> +    PLUGIN_BIN_DIR="$PLUGIN_ROOT/bin/64bit"
> +    mkdir -p "$PLUGIN_BIN_DIR"
> +    mv libimage-reaction.so "$PLUGIN_BIN_DIR/"
> +    mv ../data "$PLUGIN_ROOT/"
> +  '';

Also I don't know if the default `installPhase` does something here, but you may consider using `postInstall` to adjust whatever `installPhase` would do.

BTW if you override `installPhase` as you did you also have to add `runHook preInstall` and `runHook postInstall`.
