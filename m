From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Sat, 13 Dec 2025 20:27:34 +0000
Message-ID: <427541.rc2616512463@nixpkgs.nixlore.dev>
In-Reply-To: <427541.rc2330104356@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.rc2330104356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2616512463
X-GitHub-Login: SuperSandro2000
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

> this sleep is very robust

Unless you are on a high load machine, like the high load hydra builders, where simple tasks can suddenly take a lot longer and might not be done in one second. We've seen this often before.
