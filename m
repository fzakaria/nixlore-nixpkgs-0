From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bird: Add birdc run0(8) wrapper
Date: Sat, 25 Jul 2026 15:03:52 +0000
Message-ID: <545617.rc3650381043@nixpkgs.nixlore.dev>
In-Reply-To: <545617.patch.a25f1988dc41@nixpkgs.nixlore.dev>
References: <545617@nixpkgs.nixlore.dev> <545617.patch.a25f1988dc41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545617#discussion_r3650381043
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -20,6 +20,14 @@ let
>      "CAP_NET_BIND_SERVICE"
>      "CAP_NET_RAW"
>    ];
> +  userWrapper = pkgs.writeShellApplication {
> +    name = "birdc";
> +    text = ''
> +      exec sudo -u bird \

i would prefer not to use sudo but rather probably run0. sudo is something that is hopefully removable (at least via an option) at some point so not adding new sudo commands seems like a good idea
