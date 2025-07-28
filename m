From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 18:07:59 +0000
Message-ID: <428972.rc2237484186@nixpkgs.nixlore.dev>
In-Reply-To: <428972.rc2237379355@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.rc2237379355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2237484186
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -693,6 +696,8 @@ in
>  
>      services.dbus.enable = true;
>  
> +    systemd.targets.multi-user.wants = [ "autovt@tty1.service" ];

(Ok, I moved the dependency to `getty.nix` so it can be pulled in by `getty.target` like it used to. That makes the diff this comment is on "outdated" but the rest of the conversation remains relevant)
