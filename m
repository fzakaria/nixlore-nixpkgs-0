From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 24 May 2026 19:59:12 +0000
Message-ID: <453557.rc3295223926@nixpkgs.nixlore.dev>
In-Reply-To: <453557.r4353324830@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.r4353324830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3295223926
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwaccess.nix b/nixos/modules/security/pwaccess.nix
> @@ -0,0 +1,35 @@
> [...]
> +    systemd.sockets.pwupdd.wantedBy = lib.optional config.users.mutableUsers "sockets.target"; # immutable users do not need password updating
> +    systemd.sockets.newidmapd.wantedBy = [ "sockets.target" ];
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    security.pam.services.pwupd-passwd = { };
> +
> +    # covered by account-utils via pwaccess socket-activated service

Should we add an enable flag for the `shadow` suite entirely that we can turn off here instead, to omit the package entirely, or are some of its utilities still used even with `account-utils`?
