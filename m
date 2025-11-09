From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ly: adapt test to new user selection login
Date: Sun, 09 Nov 2025 09:11:40 +0000
Message-ID: <455191.rc2507755124@nixpkgs.nixlore.dev>
In-Reply-To: <455191.patch.15bd3ae26278@nixpkgs.nixlore.dev>
References: <455191@nixpkgs.nixlore.dev> <455191.patch.15bd3ae26278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455191#discussion_r2507755124
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -39,24 +46,51 @@ in
> [...]
> +          machine.send_key("up")
> +
> +          tries = 0
> +          while wm not in machine.get_tty_text(tty).lower():
> +              machine.send_key("left")
> +              machine.sleep(0.3)
> +              if tries > 3:
> +                  machine.succeed(f"Failed to find wm:{wm} in ly")

also use `RequestedAssertionFailed()` here
