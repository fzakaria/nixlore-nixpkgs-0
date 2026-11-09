From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 09 Nov 2026 20:04:34 +0000
Message-ID: <558022.rc4517374881@nixpkgs.nixlore.dev>
In-Reply-To: <558022.rc4441921388@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.rc4441921388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4517374881
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,44 @@
> [...]
> +    machine.wait_until_succeeds("pgrep -f 'phrog.*tty1'")
> +    machine.screenshot("postboot")
> +
> +    with subtest("Log in as alice to river"):
> +      machine.sleep(5)
> +      machine.send_chars("1234\n")
> +      machine.wait_until_succeeds("pgrep -u alice river")
> +      machine.sleep(5)

A login manager entry is just a .desktop file, it can exec a script that starts a systemd unit (niri does this), but river just execs: 

```
❯ cat result/share/wayland-sessions/river.desktop
[Desktop Entry]
Name=River
Comment=A dynamic tiling Wayland compositor
Exec=river
Type=Application
```
Not sure how to do this more nicely. Checked with lsof and river doesn't seem to create any such file you could look for either.
