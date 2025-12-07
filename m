From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] startup-disk: init at 0.1.5
Date: Sun, 07 Dec 2025 11:27:52 +0000
Message-ID: <468068.rc2596245617@nixpkgs.nixlore.dev>
In-Reply-To: <468068.rc2596190029@nixpkgs.nixlore.dev>
References: <468068@nixpkgs.nixlore.dev> <468068.rc2596190029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468068#discussion_r2596245617
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/startup-disk/package.nix b/pkgs/by-name/st/startup-disk/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    tag = "${version}";
> +    hash = "sha256-258whEX6hKqfrk2aII15tuFEuB7NQUCNLEmi3OCOWV4=";
> +    domain = "gitlab.gnome.org";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    glib.dev

> GLib is pulled in transitively by libadwaita

It doesn't work like that, all dependencies need to be explicitly listed

> is it better to specifiy it explicitly in `buildInputs`?

Runtime dependencies → goes to `buildInputs`

One way to think about this is in terms of cross compilation. If you're cross compiling from aarch64 to x86_64, then, very roughly speaking, `nativeBuildInputs` is the aarch64 stuff, and `buildInputs` is the x86_64 stuff.
