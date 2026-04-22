From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: add network-online.target to after & wants
Date: Wed, 22 Apr 2026 15:16:15 +0000
Message-ID: <512315.rc3125002518@nixpkgs.nixlore.dev>
In-Reply-To: <512315.patch.8e831eb02be7@nixpkgs.nixlore.dev>
References: <512315@nixpkgs.nixlore.dev> <512315.patch.8e831eb02be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512315#discussion_r3125002518
X-GitHub-Login: pyrox0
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

This shouldn't need it in both after and wants, right? I believe after is the only one needed.
