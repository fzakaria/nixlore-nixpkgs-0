From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Wed, 23 Sep 2026 04:53:04 +0000
Message-ID: <563730.rc4079137785@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076312223@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076312223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4079137785
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  postConfigure = ''
> +    ln -s ${finalAttrs.zigDeps} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';
> +
> +  postInstall = ''
> +    install rhine.desktop -Dt $out/share/wayland-sessions
> +  '';

Yeah I'm not really clear on how to do this myself. I've tried a few different patterns and still can't get things like regreet or tuigreet to detect the river or rhine sessions. I was going to make a point to check out how standalone session packages do it, like gnome-session.

For now I'll pull it out. A user launching river could still just use `river -c rhine` or an `init` script to launch rhine, which to be fair is what I tend to do anyway.

I'd be cool coming back at this later when we (I) understand it better.
