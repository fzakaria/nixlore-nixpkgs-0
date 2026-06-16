From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: add support for hashed passwords
Date: Tue, 16 Jun 2026 09:48:40 +0000
Message-ID: <531729.rc3419702924@nixpkgs.nixlore.dev>
In-Reply-To: <531729.rc3410444031@nixpkgs.nixlore.dev>
References: <531729@nixpkgs.nixlore.dev> <531729.rc3410444031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531729#discussion_r3419702924
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -69,6 +69,17 @@ in
>        description = "Whether to open the firewall for the specified port.";
>      };
>  
> +    hashedPasswords = mkOption {

> Most users should never change this value after the initial install, for any reason, even if you’ve upgraded your system to a new NixOS release.

From the description of the stateVersion option.
Because of this i would like to have a option to enable it for people who are on older state versions.
Yes they can also use an override, but by that argument everyone can write their own modules as well.

TL;DR the goal is not to make an option to disable it, but one to enable it on older state versions.
