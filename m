From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Sat, 31 Jan 2026 21:22:00 +0000
Message-ID: <485007.rc2750031715@nixpkgs.nixlore.dev>
In-Reply-To: <485007.rc2741064661@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev> <485007.rc2741064661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#discussion_r2750031715
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -497,12 +497,7 @@ let
> [...]
> -      # Partial revert of https://github.com/chromium/chromium/commit/3687976b0c6d36cf4157419a24a39f6770098d61
> -      # allowing us to use our rustc and our clang.
> -      ./patches/chromium-129-rust.patch
> -    ]
> -    ++ lib.optionals (versionRange "140" "141") [
> +    ++ lib.optionals (!chromiumVersionAtLeast "141") [
>        # Rebased variant of the patch above due to
>        # https://chromium-review.googlesource.com/c/chromium/src/+/6665907

Done
