From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-image-reaction: init at 1.3
Date: Mon, 15 Dec 2025 16:58:00 +0000
Message-ID: <471024.rc2620168219@nixpkgs.nixlore.dev>
In-Reply-To: <471024.patch.1c90e132ed86@nixpkgs.nixlore.dev>
References: <471024@nixpkgs.nixlore.dev> <471024.patch.1c90e132ed86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471024#discussion_r2620168219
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

Usually in nixpkgs you don't use `mv` in the `installPhase` but you copy. There is also the `install` command which can be useful to set permissions and create a target directory in a single command.
