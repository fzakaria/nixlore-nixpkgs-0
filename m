From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ly: adapt test to new user selection login
Date: Sun, 09 Nov 2025 09:11:24 +0000
Message-ID: <455191.rc2507754954@nixpkgs.nixlore.dev>
In-Reply-To: <455191.patch.15bd3ae26278@nixpkgs.nixlore.dev>
References: <455191@nixpkgs.nixlore.dev> <455191.patch.15bd3ae26278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455191#discussion_r2507754954
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -39,24 +46,51 @@ in
> [...]
> +      def navigate_user(machine, username, wm, tty="1"):
> +          wm = wm.lower()
> +          tries = 0
> +          while username not in machine.get_tty_text(tty):
> +              machine.send_key("left")
> +              machine.sleep(0.3)
> +              if tries > 3:
> +                  machine.succeed(f"Failed to find user:{username} in ly")

import `RequestedAssertionFailed` from the test driver and replace `machine.succeed with
```
RequestedAssertionFailed(f"Failed to find user:{username} in ly")
```
