From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Mon, 17 Nov 2025 03:57:21 +0000
Message-ID: <462071.rc2532615304@nixpkgs.nixlore.dev>
In-Reply-To: <462071.rc2532509345@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.rc2532509345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2532615304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    done
> +
> +    install -D --mode=644 \
> +      "$src"/assets/logo.svg \
> +      "$out"/share/icons/hicolor/scalable/apps/drawy.svg
> +
> +    install -D --mode=644 \
> +      "$src"/deploy/appimage/AppDir/usr/share/applications/drawy.desktop \

I tried that, but it won't work for some reason.

`install: cannot stat 'assets/logo-16.png': No such file or directory`

It looks like the directory is changed to `/build/source/build` during `installPhase`.  I'm not sure why.
