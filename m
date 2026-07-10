From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Fri, 10 Jul 2026 09:25:51 +0000
Message-ID: <540256.rc3557821602@nixpkgs.nixlore.dev>
In-Reply-To: <540256.patch.246189d433c7@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev> <540256.patch.246189d433c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#discussion_r3557821602
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immichframe.nix b/nixos/tests/web-apps/immichframe.nix
> @@ -133,11 +149,8 @@ in
> [...]
>      # Wait for a photo to be displayed.
> -    machine.wait_for_x()
> -    machine.execute("xterm -e 'firefox --kiosk http://localhost:8002' >&2 &")
> -    machine.wait_for_window("immichFrame")
> -    _, active_window = machine.execute("xdotool getactivewindow")
> -    machine.succeed(f"xdotool windowsize {quote(active_window.strip())} 100% 100%")
> +    machine.execute("su - ${user} -c 'firefox --kiosk http://localhost:8002' >&2 & disown")
> +    machine.wait_for_window('Mozilla Firefox')

Probably can just delete this since evidently the titlebar text changed once and kiosk mode makes it fullscreen anyway
