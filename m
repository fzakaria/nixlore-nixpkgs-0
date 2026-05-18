From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopuz: init at 0.6.0
Date: Mon, 18 May 2026 11:33:18 +0000
Message-ID: <518849.rc3258540374@nixpkgs.nixlore.dev>
In-Reply-To: <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
References: <518849@nixpkgs.nixlore.dev> <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518849#discussion_r3258540374
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  webkitgtk_4_1 ? null,
> +  gtk3 ? null,
> +  libsoup_3 ? null,
> +  glib-networking ? null,
> +  alsa-lib ? null,
> +  xdotool ? null,
> +  wayland ? null,
> +  dbus ? null,

Those being null will mean those dependencies are not actually added anywhere, i.e., the deps are actually "missing". I assume you meant to install them on Linux *only*, but this is not how you want to do it. Just drop all `? null` checks here, otherwise you'll just be adding `null` to `nativeBuildInputs` and `buildInputs` several times over.

P.S. `?` is just a non-dynamic variant of <https://noogle.dev/f/builtins/hasAttr/> so this doesn't do what I think it was intended to do.
