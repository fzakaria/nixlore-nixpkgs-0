From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rofi: 1.7.9.1 -> 2.0.0
Date: Sun, 07 Sep 2025 03:10:51 +0000
Message-ID: <440189.rc2328458216@nixpkgs.nixlore.dev>
In-Reply-To: <440189.rc2328364004@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev> <440189.rc2328364004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189#discussion_r2328458216
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -1,42 +1,48 @@
> [...]
>    meson,
>    ninja,
> -  pkg-config,
> -  libxkbcommon,
> +  pandoc,
>    pango,
> +  pkg-config,
> +  stdenv,

Hmm we could only have `waylandSupport`, and use it as `condition` or `!condition` for the build flags.
But then we can't disable x11 build :thinking: (but do we actually want this?)
