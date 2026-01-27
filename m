From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tixati: init at 3.42
Date: Tue, 27 Jan 2026 06:47:57 +0000
Message-ID: <483026.rc2730507981@nixpkgs.nixlore.dev>
In-Reply-To: <483026.patch.b40906ccaa6b@nixpkgs.nixlore.dev>
References: <483026@nixpkgs.nixlore.dev> <483026.patch.b40906ccaa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483026#discussion_r2730507981
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tixati/package.nix b/pkgs/by-name/ti/tixati/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 tixati $out/bin/tixati
> +    install -Dm644 tixati.png $out/share/pixmaps/tixati.png
> +    install -Dm644 tixati.desktop $out/share/applications/tixati.desktop
> +
> +    substituteInPlace $out/share/applications/tixati.desktop \
> +      --replace-fail "Exec=tixati" "Exec=$out/bin/tixati"

I think it is fine to not do this.

reason being, the deskop file being installed means likely it is added to `environment.systemPackages` or home-manager's `home.packages` in both cases it will be available in the PATH.

A con of adding absolute nix store path `$out/bin/..` to the desktop file is that you are required to restart your WM (DE) for the desktop files to pickup the new version.
