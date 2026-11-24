From: "rodrada" <rodrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.48 -> 1.54.2
Date: Tue, 24 Nov 2026 13:29:53 +0000
Message-ID: <586518.rc4680675066@nixpkgs.nixlore.dev>
In-Reply-To: <586518.patch.8df2f0d65fc2@nixpkgs.nixlore.dev>
References: <586518@nixpkgs.nixlore.dev> <586518.patch.8df2f0d65fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586518#discussion_r4680675066
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
> @@ -2,29 +2,51 @@
> [...]
> +    # modules are all exported through GIO_EXTRA_MODULES, so they leak into the
> +    # AppImage's environment and fail to load. Drop it and rely on the modules the
> +    # AppImage ships instead, which are built against its own GLib.
> +    wrapProgram $out/bin/${finalAttrs.pname} --unset GIO_EXTRA_MODULES
> +  '';
> +
> +  # The bundled libsecret/libgcrypt need libgpg-error, which upstream does not ship.
> +  extraPkgs = pkgs: [ pkgs.libgpg-error ];

This should no longer be necessary after #583037. Please remove it.
