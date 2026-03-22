From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Sun, 22 Mar 2026 09:20:32 +0000
Message-ID: <499538.rc2971295598@nixpkgs.nixlore.dev>
In-Reply-To: <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2971295598
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    mkdir -p "$out/bin" "$out/lib/xperifirm" "$out/etc/gtk-2.0"
> +    cp "${exe}" "$out/lib/xperifirm"
> +
> +    # Force GTK2 light theme to avoid dark theme readability issues
> +    cat >"$out/etc/gtk-2.0/gtkrc" <<'EOF'
> +    gtk-theme-name = "Adwaita"
> +    gtk-application-prefer-dark-theme = 0
> +    EOF

Will all GTK 2 applications be affected if this package is installed to `environment.systemPackages`? It may be safer to put it in somewhere like `$out/share/xperifirm`.
