From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 17:26:56 +0000
Message-ID: <556710.rc3874143437@nixpkgs.nixlore.dev>
In-Reply-To: <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3874143437
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -413,10 +413,17 @@ in
> [...]
> +
> +    systemd.sockets.fail2ban = {
> +      wantedBy = [
> +        "sockets.target"
> +        "fail2ban.service"
> +      ];
> +      listenStreams = [
> +        ""

Curious to know why this empty string entry is neccesary. The systemd manpage reads:

> If the empty string is assigned to any of these options, the list of addresses to listen on is reset, all prior uses of any of these options will have no effect.

But I don't immediately see why there would be multiple instances of `listenStreams` while using the defaults, and even for the module consumer it might still be nice to add additional `listenStreams` (if there are a poweruser), so now they are forced to `mkAfter` those definitions for no apparent reason.
