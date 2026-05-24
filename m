From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 24 May 2026 21:35:07 +0000
Message-ID: <453557.rc3295335762@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc3295223926@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc3295223926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3295335762
X-GitHub-Login: PaulGrandperrin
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

> Shadow gives `mount`/`umount`, which is independent of `account-utils` here. That is a whole mess of its own, especially in connection with fuse things, see e.g. #523349. As much as it pains me to say, i do not see a clear way of removing that any time soon, and as such a global toggle for `util-linux` suid bits likely makes little sense.
> 
> Edit: Threw too much stuff together, context switches are hard. I somehow missed we were talking about shadow, sorry

I better understand your reaction to my PR now that I see your PR ;-)

I edited my comment about your idea of patching `util-linux`. I think it might make sense for them even if they don't care about our specific issue with how NixOS works.

TLDR: If we eventually drop support for fstab user mounts, we could drop suid from both `mount` and `umount`, cool right?
