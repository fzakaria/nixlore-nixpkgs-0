From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flectar-mail: init at 0.1.0-alpha.7
Date: Wed, 11 Nov 2026 04:43:47 +0000
Message-ID: <583789.rc4534085711@nixpkgs.nixlore.dev>
In-Reply-To: <583789.patch.f45996359ceb@nixpkgs.nixlore.dev>
References: <583789@nixpkgs.nixlore.dev> <583789.patch.f45996359ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583789#discussion_r4534085711
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flectar-mail/package.nix b/pkgs/by-name/fl/flectar-mail/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  postInstall = ''
> +    # The flag only removes AppImage-specific keys from the desktop metadata.
> +    python3 scripts/stage-linux-metadata.py --flatpak "$TMPDIR/metadata"
> +
> +    cp -r "$TMPDIR/metadata/usr/share" "$out/share"
> +    substituteInPlace "$out/share/applications/com.flectar.mail.desktop" \
> +      --replace-fail 'Exec=flectar-mail' "Exec=$out/bin/flectar-mail"

should not use absolute path in desktop specification file, see #308324
