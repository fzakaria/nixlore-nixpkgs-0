From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Mon, 12 Oct 2026 20:40:59 +0000
Message-ID: <563730.rc4252141260@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076312223@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076312223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4252141260
X-GitHub-Login: Atemu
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

I do it via UWSM, which I can highly recommend for wayland session definition:

https://github.com/Atemu/nixos-config/blob/8b0fa05ab234a22c69bd906b58a9060882918539/modules/desktop/river/rhine.nix#L33-L44

Rhine itself then simply is a systemd session service that runs independently of the compositor – as things should be.
