From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Tue, 09 Sep 2025 16:33:28 +0000
Message-ID: <427541.rc2334184859@nixpkgs.nixlore.dev>
In-Reply-To: <427541.rc2330104356@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.rc2330104356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2334184859
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -64,5 +69,20 @@ in
>        machineNoX11.wait_for_file("/run/user/${toString user.uid}/sway-ipc.*.sock")
>        machineNoX11.sleep(5)
>        machineNoX11.screenshot("sway")
> +
> +      machineShell.wait_until_tty_matches("1", "password:")
> +      machineShell.send_key("ctrl-alt-f1")
> +      machineShell.sleep(1)

Not that I am aware of. (Well, we could wait for screen content but I think that is overkill when a wait suffices.)
Aside from that, this sleep is very robust: Switching terminals is not instant, so we need to wait a little bit, but 1 second (in VM time!) is ample to be on the safe side here.
