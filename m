From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: 0.4.1 -> 0.5.0
Date: Mon, 22 Dec 2025 08:52:42 +0000
Message-ID: <472855.rc2639120163@nixpkgs.nixlore.dev>
In-Reply-To: <472855.patch.d1a0237f7896@nixpkgs.nixlore.dev>
References: <472855@nixpkgs.nixlore.dev> <472855.patch.d1a0237f7896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472855#discussion_r2639120163
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -28,47 +24,46 @@ let
> [...]
> +    (lib.makeBinPath (
> +      [
> +        dhcpcd
> +        passt
> +        (placeholder "out")
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.isAarch64 [ fex ]
> +    ))

Noted on matrix, `socat` is required for pulseaudio proxying.

To verify, check for `/run/user/$(id -u)/pulse/native`

Apparently this was just missed. I'd appreciate if you add, in a separate commit here, `socat` to the list here.
