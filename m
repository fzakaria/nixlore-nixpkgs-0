From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Wed, 11 Feb 2026 13:16:26 +0000
Message-ID: <468728.rc2793242427@nixpkgs.nixlore.dev>
In-Reply-To: <468728.rc2792638352@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev> <468728.rc2792638352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2793242427
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp data/com.stremio.Stremio.desktop $out/share/applications/com.stremio.Stremio.desktop
> +
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp data/icons/com.stremio.Stremio.svg $out/share/icons/hicolor/scalable/apps/com.stremio.Stremio.svg
> +
> +    cp data/server.js $out/bin/server.js

> Actually, would that really be a problem? `server.js` doesn't have the executable bit.

I would say so since it's just not the right place to have something which shouldn't be run. It causes side effects like shell autocompletion wanting to fill for `server.js` and other things.

Your solution is pretty much the same as what I was thinking, nice :)
