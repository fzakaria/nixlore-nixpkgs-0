From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: add network-online.target to after & wants
Date: Thu, 23 Apr 2026 09:58:23 +0000
Message-ID: <512315.rc3129925539@nixpkgs.nixlore.dev>
In-Reply-To: <512315.rc3125002518@nixpkgs.nixlore.dev>
References: <512315@nixpkgs.nixlore.dev> <512315.rc3125002518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512315#discussion_r3129925539
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -112,6 +112,8 @@ in
>      systemd.services.thelounge = {
>        description = "The Lounge web IRC client";
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];

see https://unix.stackexchange.com/questions/518591/is-it-needed-to-specify-a-systemd-unit-both-on-wants-and-after-lines-or-is: after means that if both are started at the same time, it will start this one after `network-online.target` is ready, but if only this is started, it will ignore `network-online.target`; wants means that this one always needs `network-online.target`

I think with `network-online.target` there is very little distinction because `network-online.target` will be started anyways / as a target will just be reached at some point
imo either of the two make sense in this case; `after` would technically allow debugging without having network (idk what that would be needed for but why not) and do everything `wants` does too if i understand everything correctly
