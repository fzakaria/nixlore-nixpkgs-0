From: "joncorv" <joncorv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmrs-gui: init at 1.5.1
Date: Wed, 03 Dec 2025 06:27:18 +0000
Message-ID: <467311.rc2583808429@nixpkgs.nixlore.dev>
In-Reply-To: <467311.rc2583581507@nixpkgs.nixlore.dev>
References: <467311@nixpkgs.nixlore.dev> <467311.rc2583581507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467311#discussion_r2583808429
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs/package.nix b/pkgs/by-name/nm/nmrs/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    wayland
> +    glib
> +    gobject-introspection
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  doCheck = false;

ok fantastic, this builds successfully. 2 tests were needed to be skipped. I'll push now.

```
  checkFlags = [
    # these 2 tests try to initialize GTK, which isn't avail in sandbox.
    "--skip=app_initializes_without_panic"
    "--skip=style_css_loads"
  ];
```
