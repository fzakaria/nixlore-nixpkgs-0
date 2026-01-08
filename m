From: "siphc" <siphc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: 0-unstable-2025-12-06 -> 0-unstable-2026-01-23
Date: Thu, 08 Jan 2026 00:07:51 +0000
Message-ID: <476153.rc2670448112@nixpkgs.nixlore.dev>
In-Reply-To: <476153.rc2666645137@nixpkgs.nixlore.dev>
References: <476153@nixpkgs.nixlore.dev> <476153.rc2666645137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476153#discussion_r2670448112
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
> @@ -4,45 +4,33 @@
> [...]
>    ];
>  
>    # Clipboard support on X11 and Wayland
> -  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> -    makeWrapper
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    libx11
>    ];

Apparently since `libx11` is only required for some include headers in cgo that isn't used at all by discordo, we can just remove those cgo files when compiling from source. I don't think doing that would be advisable here however. Let me know what you think. I will test `wl-clipboard` and send a patch tonight.
