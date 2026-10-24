From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ly-lock: init at 0.1.1; nixos/ly-lock: init module
Date: Sat, 24 Oct 2026 16:10:26 +0000
Message-ID: <576925.rc4367684156@nixpkgs.nixlore.dev>
In-Reply-To: <576925.patch.51a0f828b114@nixpkgs.nixlore.dev>
References: <576925@nixpkgs.nixlore.dev> <576925.patch.51a0f828b114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576925#discussion_r4367684156
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly-lock/package.nix b/pkgs/by-name/ly/ly-lock/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    makeWrapperArgs+=(
> +      "''${gappsWrapperArgs[@]}"
> +      --set LY_LOCK_LAYER_SHELL ${gtk4-layer-shell}/lib/libgtk4-layer-shell.so.0
> +    )
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 pam/ly-lock $out/etc/pam.d/ly-lock

This is already handled by the NixOS module, so the `postInstall` step seems redundant.
