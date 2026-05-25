From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Mon, 25 May 2026 14:46:41 +0000
Message-ID: <453557.rc3298758248@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc3295223926@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc3295223926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3298758248
X-GitHub-Login: GrimmTheShrimp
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

I took a look, disabling the entire shadow module here would be too intrusive. It sets up pam and uid things, as well as `su`/`sg` which are not directly replaced by `account-utils` (`run0` is the better tool for those). Disabling the suid wrappers themselves is probably the best option.
