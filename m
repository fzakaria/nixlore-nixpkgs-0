From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Wed, 15 Jul 2026 06:54:48 +0000
Message-ID: <540256.rc3585101233@nixpkgs.nixlore.dev>
In-Reply-To: <540256.rc3585096777@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev> <540256.rc3585096777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#discussion_r3585101233
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immichframe.nix b/nixos/tests/web-apps/immichframe.nix
> @@ -133,11 +148,7 @@ in
> [...]
>  
>      # Wait for a photo to be displayed.
> -    machine.wait_for_x()
> -    machine.execute("xterm -e 'firefox --kiosk http://localhost:8002' >&2 &")
> -    machine.wait_for_window("immichFrame")
> -    _, active_window = machine.execute("xdotool getactivewindow")
> -    machine.succeed(f"xdotool windowsize {quote(active_window.strip())} 100% 100%")
> +    machine.execute("su - ${user} -c 'firefox --kiosk http://localhost:8002' >&2 & disown")

(I can't seem to mark this resolved, please do so)
