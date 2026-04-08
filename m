From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix modprobe
Date: Wed, 08 Apr 2026 06:46:42 +0000
Message-ID: <507397.rc3049622346@nixpkgs.nixlore.dev>
In-Reply-To: <507397.patch.d36077c0b686@nixpkgs.nixlore.dev>
References: <507397@nixpkgs.nixlore.dev> <507397.patch.d36077c0b686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507397#discussion_r3049622346
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -792,6 +792,10 @@ in
>        path = [ pkgs.util-linux ];
>        overrideStrategy = "asDropin";
>      };
> +    systemd.services."modprobe@" = {
> +      restartIfChanged = false;
> +      serviceConfig.ExecSearchPath = lib.makeBinPath [ pkgs.kmod ];

TIL `ExecSearchPath` lol
