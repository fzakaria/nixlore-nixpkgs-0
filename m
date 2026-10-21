From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Wed, 21 Oct 2026 23:56:56 +0000
Message-ID: <577087.rc4343195158@nixpkgs.nixlore.dev>
In-Reply-To: <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev> <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#discussion_r4343195158
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
> @@ -2,62 +2,103 @@
> [...]
>    nativeBuildInputs = [
>      pkg-config
> -    gdk-pixbuf
>      rgbds
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    # glib and wrapGAppsHook3 are needed to make the Open ROM menu work.
> +    gdk-pixbuf

Is it glib, pixbuf and wtapGApps or just glib and gdk-pixbuf
