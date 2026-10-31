From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Sat, 31 Oct 2026 16:42:28 +0000
Message-ID: <580569.rc4432467769@nixpkgs.nixlore.dev>
In-Reply-To: <580569.rc4429790339@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.rc4429790339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4432467769
X-GitHub-Login: staticdev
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

Agreed. I did a cleanup.
