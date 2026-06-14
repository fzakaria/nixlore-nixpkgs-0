From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 14 Jun 2026 01:46:39 +0000
Message-ID: <453557.rc3408874000@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc3391373281@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc3391373281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3408874000
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/account-utils.nix b/nixos/modules/security/account-utils.nix
> @@ -0,0 +1,38 @@
> [...]
> +    systemd.packages = [ cfg.package ];
> +    systemd.sockets.pwaccessd.wantedBy = [ "sockets.target" ];
> +    systemd.sockets.pwupdd.wantedBy = lib.optional config.users.mutableUsers "sockets.target"; # immutable users do not need password updating
> +    systemd.sockets.newidmapd.wantedBy = [ "sockets.target" ];
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    security.pam.services.pwupd-passwd = { };

oh huh, i didn't even realize it was a segfault, i thought i was just holding it wrong (i'm not exactly a mutable users user :p). thanks for investigating and fixing it, it seems to work great now!
