From: "mothzarella" <mothzarella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: migrate from electron_40 to electron_42
Date: Fri, 17 Jul 2026 10:37:28 +0000
Message-ID: <542528.rc3602447153@nixpkgs.nixlore.dev>
In-Reply-To: <542528.rc3602376356@nixpkgs.nixlore.dev>
References: <542528@nixpkgs.nixlore.dev> <542528.rc3602376356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542528#discussion_r3602447153
X-GitHub-Login: mothzarella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -8,7 +8,7 @@
>    makeDesktopItem,
>    copyDesktopItems,
>    vencord,
> -  electron_40,
> +  electron_42,

Electron is pinned per major version (electron_40,42) cuz each app specifies a tested major in its `package.json`. Electron often bump chromium/node, breaking native modules or api. Always tracking latest would break reproducibility, binary cache and possibly the app itself.
