From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: init at 2025.10.23
Date: Thu, 27 Aug 2026 16:49:51 +0000
Message-ID: <549881.rc3873870653@nixpkgs.nixlore.dev>
In-Reply-To: <549881.patch.f408be23b2fe@nixpkgs.nixlore.dev>
References: <549881@nixpkgs.nixlore.dev> <549881.patch.f408be23b2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549881#discussion_r3873870653
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +    dontBuild = true;
> +
> +    passthru.updateScript = unstableGitUpdater { };
> +
> +    postPatch = ''
> +      patchShebangs themes/install.sh
> +    '';

```suggestion
      sed -i \
        -e '/gtkrc\.sh/d' \
        -e '/# GTK2 Themes/d' \
        -e '/"''${THEME_DIR}\/gtk-2.0/d' \
        -e '/make_gtkrc /d' \
        themes/install.sh
    '';
```
