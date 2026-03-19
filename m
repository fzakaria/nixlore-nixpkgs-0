From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-homed: fix firstboot prompt flow
Date: Thu, 19 Mar 2026 13:42:34 +0000
Message-ID: <501288.rc2960142717@nixpkgs.nixlore.dev>
In-Reply-To: <501288.patch.b295a55c83c3@nixpkgs.nixlore.dev>
References: <501288@nixpkgs.nixlore.dev> <501288.patch.b295a55c83c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501288#discussion_r2960142717
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-homed.nix b/nixos/tests/systemd-homed.nix
> @@ -46,20 +55,17 @@ in
> [...]
>        machine.send_chars("${initialPassword}\n")
>        machine.wait_until_tty_matches("1", "(repeat)")
>        machine.send_chars("${initialPassword}\n")
> +      machine.wait_for_unit("systemd-homed-firstboot.service")
> +
> +    # The firstboot wizard doesn't prompt for groups or shell; set them here
> +    # so the later sudo and login subtests work.
> +    machine.succeed("homectl update ${username} --offline -G wheel --shell=/bin/sh")

We can get rid of the `--shell` here, since the default is already `/run/current-system/sw/bin/bash`. That way it will also test that this default is being used correctly 🙂 (instead of the upstream hardcoded default `/bin/bash`)
