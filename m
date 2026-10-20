From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Tue, 20 Oct 2026 00:13:47 +0000
Message-ID: <543078.rc4320175594@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4243365974@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4243365974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4320175594
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
> @@ -0,0 +1,104 @@
> [...]
> +        machine.wait_for_window("input-test", timeout=dt.timedelta(seconds=30))
> +
> +    def focus_terminal_in_viewer(window: str) -> None:
> +        xdotool("windowraise", window)
> +        xdotool("windowfocus", "--sync", window)
> +        xdotool("mousemove", "--window", window, "150", "200")
> +        xdotool("click", "1")
> +        time.sleep(1)

We need some time for the click in the VNC viewer to reach the terminal window.

But yes, sleep is not ideal. I am replacing it with a wait over the expected result from `xdotool getwindowfocus getwindowname`.
