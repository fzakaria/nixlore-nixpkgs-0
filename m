From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Mon, 20 Jul 2026 13:07:30 +0000
Message-ID: <543621.rc3614486357@nixpkgs.nixlore.dev>
In-Reply-To: <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3614486357
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -169,9 +216,7 @@ in
>            after = [ "network.target" ];
>            wantedBy = [ "multi-user.target" ];
>            serviceConfig = {
> -            ExecStart = ''

I'm not sure I like putting the wrapper here as it further obfuscates how the app launches, it's much easier to inspect the built config file if you can see it with `systemctl cat navidrome`. How do you feel?
