From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 02:05:29 +0000
Message-ID: <497465.rc3013051149@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3012735717@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3012735717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3013051149
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +
> +    makeWrapper ${lib.getExe electron_40} $out/bin/t3code-desktop \
> +      --add-flags "$out/libexec/t3code/apps/desktop/dist-electron/main.js" \
> +      --inherit-argv0
> +
> +    install -Dm644 assets/prod/black-universal-1024.png \
> +      $out/share/icons/hicolor/1024x1024/apps/t3code.png
> +    install -Dm644 assets/prod/logo.svg \

I switched these installs to `-Dm444` to match the usual nixpkgs style for installed data files. It is not functionally required in the store, but it keeps the installed assets read-only like the rest of the packaged data.
