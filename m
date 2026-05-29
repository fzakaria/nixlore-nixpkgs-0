From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Fri, 29 May 2026 22:29:38 +0000
Message-ID: <503377.rc3327208326@nixpkgs.nixlore.dev>
In-Reply-To: <503377.rc3314697352@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev> <503377.rc3314697352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#discussion_r3327208326
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-thumbnailer/package.nix b/pkgs/by-name/gl/glycin-thumbnailer/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    mkdir -p $out/share/thumbnailers
> +    (
> +      shopt -s failglob
> +
> +      for thumbnailer in ../glycin-loaders/glycin-*/glycin-*.thumbnailer.in; do
> +        substitute "$thumbnailer" "$out/share/thumbnailers/$(basename "''${thumbnailer%.in}")" \
> +          --subst-var-by "BINDIR" "$out/bin"
> +      done

Nice catch, thanks!

An [upstream comment](https://gitlab.gnome.org/GNOME/glycin/-/merge_requests/38#note_2141040) on the PR that added raw support suggests that the raw loader is not built by default because it is considered experimental, so I opted to allow configuring the set of loaders to be built via an extra input to glycin-loaders while preserving the upstream default. (Plus, I'm noticing a strong red/magenta color shift on raw thumbnails, which is probably not intended and could be another reason for the raw loader's current experimental status.)
