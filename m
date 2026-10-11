From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sun, 11 Oct 2026 21:48:29 +0000
Message-ID: <543078.rc4243365974@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.2d3192e5e50c@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.2d3192e5e50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4243365974
X-GitHub-Login: Ma27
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

What's the reason for the sleep here? Given the project builders are sometimes quite loaded, this looks like a candidate for flakiness.

Any reason we can't wrap subsequent steps in a retry?
