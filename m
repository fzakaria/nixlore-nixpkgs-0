From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Sat, 31 Oct 2026 01:24:06 +0000
Message-ID: <580569.rc4429790339@nixpkgs.nixlore.dev>
In-Reply-To: <580569@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4429790339
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
> @@ -7,14 +7,43 @@
> [...]
>            environment = {
>              DOWNLOAD_FOLDER = "/var/lib/aurral-downloads";
>            };
>          };
> +
> +        # Run in Aurral's sandbox to catch restrictions on the additional TCP
> +        # and UDP sockets used by the live-share listener and cloudflared.
> +        systemd.services.aurral.serviceConfig.ExecStartPre =

This seems to test systemd behavior and zero aurral code? I don't think we should do it.
