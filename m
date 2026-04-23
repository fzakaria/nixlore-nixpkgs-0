From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: add network-online.target to after & wants
Date: Thu, 23 Apr 2026 10:08:53 +0000
Message-ID: <512315.rc3129991522@nixpkgs.nixlore.dev>
In-Reply-To: <512315.rc3125002518@nixpkgs.nixlore.dev>
References: <512315@nixpkgs.nixlore.dev> <512315.rc3125002518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512315#discussion_r3129991522
X-GitHub-Login: TerrorJack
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

we want both `after`/`wants` as explained above, and almost all nixos service modules that require `network-online.target` has both.
