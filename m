From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-homed: fix firstboot prompt flow
Date: Thu, 19 Mar 2026 13:40:40 +0000
Message-ID: <501288.rc2960131383@nixpkgs.nixlore.dev>
In-Reply-To: <501288.patch.b295a55c83c3@nixpkgs.nixlore.dev>
References: <501288@nixpkgs.nixlore.dev> <501288.patch.b295a55c83c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501288#discussion_r2960131383
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-homed.nix b/nixos/tests/systemd-homed.nix
> @@ -22,6 +22,15 @@ in
> [...]
> +        # Disable the ANSI "chrome" (clears screen, sets scroll region) so
> +        # prompts land predictably in /dev/vcs1 for wait_until_tty_matches.
> +        # Upstream already passes --mute-console=yes which silences kernel
> +        # printk while the wizard runs, so LUKS/BTRFS spam stays off tty1.
> +        systemd.services.systemd-homed-firstboot.serviceConfig.ExecStart = [
> +          ""
> +          "homectl firstboot --prompt-new-user --prompt-shell=no --prompt-groups=no --mute-console=yes --chrome=no"
> +        ];

Hmm, why is this necessary? It builds and passes on my machine without it just fine? Plus ANSI is still just text so I don't really see how it would interfere...
