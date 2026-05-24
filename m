From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sun, 24 May 2026 14:56:51 +0000
Message-ID: <492722.rc3294838178@nixpkgs.nixlore.dev>
In-Reply-To: <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3294838178
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -266,224 +265,235 @@ in
> [...]
> +          XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-$HOME/.config}
> +
> +          # Linking the usual Guix profiles into the home directory.
> +          ${linkExportsScript}
> +
> +          # Activate all of the default Guix non-exports profiles manually.
> +          ${linkProfile "guix-home" "$HOME/.guix-home"}
> +          [ -L "$HOME/.guix-home" ] && "$HOME/.guix-home/activate"

I think -d is better, since -L will be true even for dangling symlinks.
