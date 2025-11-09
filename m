From: "ShiroDN" <ShiroDN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: backport fix high CPU usage with Wayland clipboard
Date: Sun, 09 Nov 2025 05:22:13 +0000
Message-ID: <459795.rc2507612708@nixpkgs.nixlore.dev>
In-Reply-To: <459795.rc2507444969@nixpkgs.nixlore.dev>
References: <459795@nixpkgs.nixlore.dev> <459795.rc2507444969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459795#discussion_r2507612708
X-GitHub-Login: ShiroDN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -121,6 +121,13 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/mpv-player/mpv/commit/26b29fba02a2782f68e2906f837d21201fc6f1b9.patch";
>        hash = "sha256-ANNoTtIJBARHbm5IgrE0eEZyzmNhOnbVgve7iqCBzQg=";
>      })
> +    # Fix high CPU usage with Wayland clipboard:
> +    #   https://github.com/mpv-player/mpv/pull/16140
> +    (fetchpatch {
> +      name = "fix_wayland_clipboard_high_cpu_usage.patch";
> +      url = "https://github.com/mpv-player/mpv/pull/16140/commits/d6c4bc6c2d40450829c7fd93c4f612c554ca8dda.patch";

Yeah, you're right. Commit https://github.com/mpv-player/mpv/commit/896b3400f3cad286533dbb9cc3658ce18ed9966c is fixing commit https://github.com/mpv-player/mpv/commit/d20ded876d27497d3fe6a9494add8106b507a45c , which placed the fix lines in the wrong position. I fixed it now, but both patches are needed because https://github.com/mpv-player/mpv/commit/896b3400f3cad286533dbb9cc3658ce18ed9966c depends on https://github.com/mpv-player/mpv/commit/d20ded876d27497d3fe6a9494add8106b507a45c.
