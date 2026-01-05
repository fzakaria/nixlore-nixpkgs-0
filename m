From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: 0.18 -> 0.19
Date: Mon, 05 Jan 2026 04:49:07 +0000
Message-ID: <476704.rc2660276923@nixpkgs.nixlore.dev>
In-Reply-To: <476704.patch.514ae4ea8e12@nixpkgs.nixlore.dev>
References: <476704@nixpkgs.nixlore.dev> <476704.patch.514ae4ea8e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476704#discussion_r2660276923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
> @@ -1,49 +1,51 @@
> [...]
>  
>    preFixup = ''
>      # fallback values need to be last
>      wrapProgram "$out/bin/xdg-user-dirs-update" \
>        --suffix XDG_CONFIG_DIRS : "$out/etc/xdg"
> +
> +    substituteInPlace "$out/lib/systemd/user/xdg-user-dirs.service" \
> +      --replace-fail "/usr/bin/xdg-user-dirs-update" "$out/bin/xdg-user-dirs-update"

Opened https://gitlab.freedesktop.org/xdg/xdg-user-dirs/-/merge_requests/22
