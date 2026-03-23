From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Mon, 23 Mar 2026 07:08:56 +0000
Message-ID: <499538.rc2973253522@nixpkgs.nixlore.dev>
In-Reply-To: <499538.rc2971293769@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.rc2971293769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2973253522
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    # Force GTK2 light theme to avoid dark theme readability issues
> +    cat >"$out/etc/gtk-2.0/gtkrc" <<'EOF'
> +    gtk-theme-name = "Adwaita"
> +    gtk-application-prefer-dark-theme = 0
> +    EOF
> +
> +    makeWrapper "${mono}/bin/mono" "$out/bin/XperiFirm" \

Good catch. I wasn’t seeing anyone use `getExe` for `mono` in Nixpkgs (looking for a pattern to copy) so I had assumed the `mainProgram` wasn’t set in Nixpkgs.
