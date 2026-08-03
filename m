From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-generic: init at 0.5.0
Date: Mon, 03 Aug 2026 16:50:49 +0000
Message-ID: <548873.rc3706017128@nixpkgs.nixlore.dev>
In-Reply-To: <548873.patch.bdd83025bb90@nixpkgs.nixlore.dev>
References: <548873@nixpkgs.nixlore.dev> <548873.patch.bdd83025bb90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548873#discussion_r3706017128
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 data/generic.portal -t $out/share/xdg-desktop-portal/portals
> +    install -Dm644 data/org.freedesktop.impl.portal.desktop.generic.service -t $out/share/dbus-1/services
> +    install -Dm644 data/xdg-desktop-portal-generic.service -t $out/share/systemd/user
> +
> +    mkdir -p $out/libexec
> +    mv $out/bin/xdg-desktop-portal-generic $out/libexec/
> +    rmdir $out/bin

`postInstall` moves the only executable out of `$out/bin` into `$out/libexec` and then removes `$out/bin`. That breaks `meta.mainProgram`/`lib.getExe` expectations and makes `nix run .#xdg-desktop-portal-generic` (and other tooling that looks in `$out/bin`) fail. Keep a `$out/bin/xdg-desktop-portal-generic` entry (e.g. a symlink to the libexec binary) instead of removing the bin dir.
