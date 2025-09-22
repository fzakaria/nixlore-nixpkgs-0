From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Mon, 22 Sep 2025 22:21:08 +0000
Message-ID: <433154.rc2370430696@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2357348315@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2357348315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2370430696
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -697,17 +702,46 @@ in
> [...]
> +            serviceConfig = {
> +              EnvironmentFile = "-/etc/switch-root.conf";
> +              ExecStart = [
> +                ""
> +                ''systemctl --no-block switch-root /sysroot "''${NEW_INIT}"''
> +              ];
> +            };
> +          };

I mean, allowing things to be placed in between activation and switch-root is arguably a *good* thing. If someone finds they have some strange reason that's useful, why not just allow it? And anyway I've always disliked that we override the upstream service to begin with; ideally we could just use it. AIUI the only reason we don't is as a workaround that I'd really like to just fix more properly.

I mean frankly these are extraordinarily niche things to worry about, so I won't mind if we just merge it the way you have it now. But one day I'd like to make changes :P
