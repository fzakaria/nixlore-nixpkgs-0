From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-logind: allow service reloads to apply new configuration
Date: Wed, 27 May 2026 18:37:42 +0000
Message-ID: <523985.rc3313031886@nixpkgs.nixlore.dev>
In-Reply-To: <523985.patch.be84ec22c5a2@nixpkgs.nixlore.dev>
References: <523985@nixpkgs.nixlore.dev> <523985.patch.be84ec22c5a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523985#discussion_r3313031886
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -64,13 +64,15 @@
> [...]
> +    # However, reloading the service seems to do the trick of loading new configuration without breaking anything.
>      # - upstream commit: https://cgit.freedesktop.org/xorg/xserver/commit/?id=dc48bd653c7e101
>      # - systemd announcement: https://github.com/systemd/systemd/blob/22043e4317ecd2bc7834b48a6d364de76bb26d91/NEWS#L103-L112
>      # - this might be addressed in the future by xorg
>      #systemd.services.systemd-logind.restartTriggers = [ config.environment.etc."systemd/logind.conf".source ];
>      systemd.services.systemd-logind.restartIfChanged = false;
>      systemd.services.systemd-logind.stopIfChanged = false;
> +    systemd.services.systemd-logind.reloadIfChanged = true;

should probably just set `reloadIfChanged = true;` and remove the `restartIfChanged` and `stopIfChanged` lines.
