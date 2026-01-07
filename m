From: "siphc" <siphc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: 0-unstable-2025-12-06 -> 0-unstable-2026-01-23
Date: Wed, 07 Jan 2026 00:05:15 +0000
Message-ID: <476153.rc2666645137@nixpkgs.nixlore.dev>
In-Reply-To: <476153.patch.e5d12e124cd5@nixpkgs.nixlore.dev>
References: <476153@nixpkgs.nixlore.dev> <476153.patch.e5d12e124cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476153#discussion_r2666645137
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

@Arian-D Thanks for the heads up. Do you have a Wayland compositor available for testing? I'm personally using X11, and since including libx11 worked for me, I forgot to consider that some users would be on Wayland. Would including `wl-clipboard` in `wrapProgram` suffice?
