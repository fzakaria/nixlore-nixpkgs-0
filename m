From: "the-dipsy" <the-dipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sfwbar: fails to render SVGs because of missing wrapGAppsHook
Date: Mon, 04 Aug 2025 00:38:23 +0000
Message-ID: <430793.c3148822754@nixpkgs.nixlore.dev>
In-Reply-To: <430793@nixpkgs.nixlore.dev>
References: <430793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430793#issuecomment-3148822754
X-GitHub-Login: the-dipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason appears to be the missing GDK_PIXBUF_MODULE_FILE environment variable. Setting it manually (`export GDK_PIXBUF_MODULE_FILE="/run/current-system/sw/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"`) seems to fix the issue.

As far as I understand, the package could be fixed by removing the [`postFixup`](https://github.com/NixOS/nixpkgs/blob/7e9d60287c0001a9c8c776839021772499a3c1d8/pkgs/by-name/sf/sfwbar/package.nix#L50) field and adding `wrapGAppsHook3` to the function signature and to `nativeBuildInputs` instead.
