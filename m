From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 20 Aug 2026 14:06:28 +0000
Message-ID: <544393.rc3822281228@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3636708745@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3636708745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3822281228
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +      allowedUDPPorts = [
> +        5353
> +        47998
> +        47999
> +        48000
> +        48002
> +        48010
> +      ];

(Reposting since I had posted the review *after* Sandro's last comment but GitHub insists on displaying it before now...)

I don't know much about zeroconf/avahi, but the moonlight Android client is unable to discover my moonshine instance unless UDP port 5353 is opened here.

Side note: Would be nice to add descriptive comments for the rest matching https://github.com/hgaiser/moonshine/blob/main/nix/module.nix#L224-L234 so that it's not just a bunch of magic numbers.
