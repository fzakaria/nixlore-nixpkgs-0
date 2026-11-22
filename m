From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 32.2.2 -> 33.0.3, update & fix plugins with OBS 33
Date: Sun, 22 Nov 2026 14:12:24 +0000
Message-ID: <591735.rc4658446211@nixpkgs.nixlore.dev>
In-Reply-To: <591735.rc4658433533@nixpkgs.nixlore.dev>
References: <591735@nixpkgs.nixlore.dev> <591735.rc4658433533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591735#discussion_r4658446211
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
> @@ -28,16 +28,34 @@ symlinkJoin {
> [...]
> +        mkdir "$out/lib/obs-studio-plugins/$name"
> +        ln -s "$module" "$out/lib/obs-studio-plugins/$name/$name.so"
> +        data="${pluginsJoined}/share/obs/obs-modules/plugins/$name"
> +        if [ -d "$data" ]; then
> +          ln -s "$data" "$out/lib/obs-studio-plugins/$name/data"
> +        fi
> +      done
> +

Done, thanks!
