From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Wed, 15 Jul 2026 06:54:04 +0000
Message-ID: <540256.rc3585096777@nixpkgs.nixlore.dev>
In-Reply-To: <540256.patch.246189d433c7@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev> <540256.patch.246189d433c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#discussion_r3585096777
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

This made me realize that this is a subtle way to break future `machine.execute`s. `disown` doesn't detach stdout/stderr for the process we just disowned (in this case, `sh` running `firefox`), so that process could continue to dump its stdout to the [persistent shell we have for this machine](https://github.com/numinit/nixpkgs/blob/cb21f8f187ea7c25fffa000c37b97558dab08a95/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L1300).

I don't think this is a problem here, as you've redirected everything to stderr, which [does not get sent to the virtconsole shell that `execute` uses](https://github.com/numinit/nixpkgs/blob/cb21f8f187ea7c25fffa000c37b97558dab08a95/nixos/modules/testing/test-instrumentation.nix#L56).
