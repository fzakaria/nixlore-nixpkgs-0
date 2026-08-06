From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Thu, 06 Aug 2026 14:25:37 +0000
Message-ID: <548099.rc3729630268@nixpkgs.nixlore.dev>
In-Reply-To: <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3729630268
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +  xdg-utils,
> +  libayatana-appindicator,
> +  wrapGAppsHook3,
> +  stdenv,
> +}:
> +
> +let
> +  isCef = !stdenv.hostPlatform.isDarwin;

According to [this](https://github.com/SableClient/Sable/blob/ad45bdc7b761944fa1b560db86b42b24d5c06513/src-tauri/Cargo.toml#L113), Linux is actually the exception that uses CEF. Even if this makes no practical difference currently, logically it should therefore be checking whether we're building for Linux, not whether we're building for anything but Darwin.
