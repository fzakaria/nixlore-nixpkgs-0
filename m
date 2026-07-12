From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: fix clippy errors
Date: Sun, 12 Jul 2026 19:18:55 +0000
Message-ID: <540996.rc3566950565@nixpkgs.nixlore.dev>
In-Reply-To: <540996.rc3566359919@nixpkgs.nixlore.dev>
References: <540996@nixpkgs.nixlore.dev> <540996.rc3566359919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540996#discussion_r3566950565
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -2001,9 +2001,9 @@ won't take effect until you reboot the system.
>              // Swap entry disappeared, so turn it off.  Can't use "systemctl stop" here because
>              // systemd has lots of alias units that prevent a stop from actually calling "swapoff".
>              if *action == Action::DryActivate {
> -                eprintln!("would stop swap device: {}", &device);
> +                eprintln!("would stop swap device: {}", device);

I'd expect so.  I'll leave further improvements as followup for whoever wants to make them, though, so we can get staging unbroken.
